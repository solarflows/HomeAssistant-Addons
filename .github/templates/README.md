# Home Assistant 加载项脚手架模板指南

> 本目录维护 3 套经过生产检验的加载项骨架模板，涵盖不同的上游软件分发形态。
> 新建加载项时，请先依据下表选型，然后复制对应模板目录开始开发。

---

## 一、 模板架构选型矩阵

```mermaid
flowchart TD
    Start[新加载项立项调研] --> Check1{上游是否提供官方 Docker 镜像<br>且内部依赖极度复杂?}
    Check1 -->|是，如 Chromium/Playwright/Bun| M_Image[使用 upstream-image 模板]
    Check1 -->|否| Check2{上游 GitHub Release<br>是否提供 Linux 预编译二进制?}
    Check2 -->|是，提供多架构二进制| M_Bin[使用 binary 模板 - 强烈推荐]
    Check2 -->|否，仅提供源码| M_Src[使用 source 模板]
```

| 模板路径 | 架构策略 | 适用场景与代表 | 核心组件与机制 |
|---|---|---|---|
| [binary/](binary/) | **预编译二进制下载型**<br>*(推荐首选)* | • 上游发版提供静态二进制（GoReleaser 产物等）<br>• 代表：`lucky`, `filebrowser`, `cliproxyapi` | • 默认 `base:21.1.1` (Alpine 最小底座) + S6 overlay<br>• 强绑定 `glibc` 时才选用 `debian-base`<br>• 内置 `TARGETARCH` 架构映射与 `--retry 3 --retry-all-errors` |
| [upstream-image/](upstream-image/) | **官方镜像包装型**<br>*(复杂应用专属)* | • 上游镜像内置复杂专有环境（如 Headless 浏览器、高版本运行时）<br>• 代表：`flaresolverr`, `mcphub`, `trawl` | • **无 S6 overlay**（避免与父镜像环境冲突）<br>• 采用 `dumb-init` 规范管理进程生命周期<br>• 注入 `ha-entrypoint.sh`：原生路径直通、存量自愈探测并解析 options 转 env |
| [source/](source/) | **多阶段源码构建型**<br>*(纯源码项目)* | • 上游仅提供源码，需自主编译打包<br>• 代表：`baihu-panel`, `qinglong`, `qdtoday`, `uptime-kuma` | • Stage 1: 专用 builder（内置多代理 `GOPROXY="...,direct"` 容灾）<br>• Stage 2: 默认 `base:21.1.1` (Alpine) 最小运行时，仅当 CGO/glibc 强绑定时选用 `debian-base` |

---

## 一（补）、 基础镜像选型与同源编译边界准则

为在保持镜像极致瘦身的同时杜绝 `musl` vs `glibc` 兼容性踩坑，新建或重构加载项时遵循以下裁决边界：

1. **纯静态编译 (`CGO_ENABLED=0`)**：
   - Stage 1 可使用任意快速平台编译器（如 `golang:1.24`），Stage 2 运行时 **必须使用 `ghcr.io/hassio-addons/base:21.1.1` (Alpine)**。
2. **需要 C 扩展 / 普通 CGO (`CGO_ENABLED=1`) 的源码构建（同源对齐原则）**：
   - Stage 1 与 Stage 2 **必须保持同源系统对齐**（例如均使用 Alpine `base:21.1.1` 或 `alpine:3.24` 编译并拷贝运行库至 `base:21.1.1`），通过多阶段分层将 `build-base` / `*-dev` 工具链留在 Stage 1 丢弃，实现产物瘦身且 100% ABI 兼容。
3. **必须留守 `debian-base` (`glibc`) 的三类硬性例外**：
   - **预编译 `glibc` 对象**：如 Go 开启 `GOEXPERIMENT=boringcrypto`（内置 glibc `.syso`）、上游仅提供闭源/动态链接 `glibc` ELF（如动态插件）；
   - **运行时动态多语言生态**：容器内集成 `mise` 或需要在运行期频繁 `pip`/`npm` 安装含 C 扩展的第三方用户脚本（避免 ARM64 缺少 `musl` 轮子而现场编译失败）；
   - **重型桌面/浏览器运行时**：如内嵌 Chromium 无头浏览器、字体族、JVM 等在 `glibc` 下更稳定的组件。

---

## 二、 快速上手命令

### 步骤 1：复制目标模板
根据选型复制对应模板至新加载项目录（以 `binary` 模板为例）：

```bash
# 场景 A: 预编译二进制型 (推荐)
cp -r .github/templates/binary/ <addon-slug>/

# 场景 B: 官方镜像包装型
cp -r .github/templates/upstream-image/ <addon-slug>/

# 场景 C: 多阶段源码构建型
cp -r .github/templates/source/ <addon-slug>/
```

### 步骤 2：全局替换占位符
将目录内所有文件的占位符 `ADDON_SLUG` 替换为实际的 slug：
- Linux/macOS:
  ```bash
  find <addon-slug>/ -type f -exec sed -i 's/ADDON_SLUG/<addon-slug>/g' {} +
  ```
- Windows PowerShell:
  ```powershell
  Get-ChildItem -Path <addon-slug> -Recurse -File | ForEach-Object {
      (Get-Content $_.FullName) -replace 'ADDON_SLUG', '<addon-slug>' | Set-Content $_.FullName
  }
  ```

### 步骤 3：调整服务目录名称（针对 binary 与 source 模板）
由于 S6 服务目录名必须与 slug 严格一致，需将 `ADDON_SLUG` 目录重命名：
```bash
mv <addon-slug>/rootfs/etc/s6-overlay/s6-rc.d/ADDON_SLUG    <addon-slug>/rootfs/etc/s6-overlay/s6-rc.d/<addon-slug>/
```

### 步骤 4：填充配置并本地验证
1. 完善 `<addon-slug>/config.yaml`（端口、描述、webui）；
2. 完善 `<addon-slug>/version.yaml`（上游仓库、提取策略、构建参数）；
3. 执行最低成本本地构建验证：
   ```bash
   docker buildx build --platform linux/amd64        --build-arg APP_VERSION=1.0.0        -f <addon-slug>/Dockerfile <addon-slug> --load --tag local/<addon-slug>:check
   ```
