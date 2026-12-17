---
name: addon-troubleshooting
description: "HomeAssistant-Addons 的 Dockerfile、Shell、config.yaml、version.yaml 构建或运行故障经验与原子化排障规范。"
applyTo: ["**/*.sh", "**/Dockerfile", "**/config.yaml", "**/version.yaml"]
---

# 加载项故障排查与规范

> 新增故障记录时，按 `现象 -> 根因 -> 规约` 格式追加至对应分类。

## 全局与 CI 规约
- **Dockerfile 下载重试**：严禁裸写 `ADD https://`；强制在 Dockerfile 中使用 `curl --retry 3 --retry-all-errors`。
- **复合原因触发判断**：`Version_Check` 产生的 `REASON` 包含逗号拼接（如 `version_changed,dockerfile`）；`Release.yml` 必须先切分提取 `IS_VERSION_CHANGE` 与 `IS_FILE_TRIGGER`，严禁使用前缀匹配。
- **跨 GHA 步骤变量传递**：GitHub Actions 各步骤为独立 Shell；跨步骤读取的变量必须输出至 `$GITHUB_OUTPUT`，后续步骤通过 `${{ steps.<id>.outputs.<key> }}` 消费。
- **变更日志范围精准截取**：提交日志严格基于 `file_sha..HEAD` 范围获取并过滤 `chore(<addon>): upstream`；严禁使用无界 `-10` 兜底导致混入无关历史。
- **图标静态资产免触发**：`icon.png` 与 `logo.png` 置于加载项根目录；不纳入 CI 监控路径，增删图标不触发镜像重构。
- **服务配置默认端口**：应用配置若无默认端口会绑定 `:0` 导致端口映射失效；生成初始配置时必须显式填入有效默认端口（如 `8317`）。
- **合并回填加载项选项**：调用 `POST /addons/self/options` 会全量覆盖选项；必须先读取合并后再执行单次请求，严禁连续分散请求。
- **配置持久同步 sidecar 机制**：采用 `/config/options_applied.json`（或未映射 `app_config` 时使用 `/data/options_applied.json`）记录已应用选项；首次启动跳过同步以防覆盖，非空且变更时覆写对应配置。
- **冷启动与看门狗窗口**：ARM 低功耗设备冷启动高负载服务（如 JVM 需 140s~200s）；Dockerfile `HEALTHCHECK` 必须按运行时阶梯配置 `start-period`（Go/Rust 二进制 30s，Node.js/Python 45~60s，重型无头浏览器/迁移 90~180s，JVM 300s），防止 Supervisor 看门狗提前误杀。
- **健康检查全链路规约**：
  - **强制免疫代理**：必须使用 `curl -sfo /dev/null --noproxy '*' --max-time <timeout>`，严禁缺少 `--noproxy '*'`，杜绝宿主/容器全局代理环境变量（`HTTP_PROXY` / `no_proxy`）将 `127.0.0.1` 环回流量劫持至外部代理造成假死；
  - **多服务解耦全覆盖**：拆分了网关与后端微服务的插件（如 `alist-tvbox` 包含 `atv-nginx:80` 与 `alist-tvbox:4567`，`cliproxyapi-cpamp` 包含 `8317` 与 `18317`），健康检查必须双轨串联（`curl ... && curl ...`），防止前端网关崩溃成为故障黑洞；
  - **优先原生静默端点**：优先请求免鉴权轻量健康检查路由（如 `/health`, `/healthz`, `/api/v1/ping`），严禁请求需要渲染 SPA 或大体积静态资源的根路径。
- **初始化与运行声明式依赖 (S6-rc v3 铁律)**：通过 `dependencies.d/legacy-cont-init` 显式保证 `cont-init.d/00-init.sh` 100% 退出 0 后 S6 才放行拉起 longrun 服务，严禁在 `run` 脚本中编写 `for` / `while` 自旋等待锁。

## 语言构建策略规范

### Python (如 qdtoday)
- C 扩展库（如 `pycurl`、`ddddocr`）必须在运行时阶段编译，禁止直接从 builder 复制。
- 使用 `pip --prefix` 时，builder 与 runtime 的 Python 次版本必须完全一致。

### Node.js (如 qinglong, uptime-kuma)
- 原生模块（如 `sqlite3`、`cpu-features`）必须在运行时阶段执行 `npm rebuild`。
- builder 与 runtime 阶段若共享原生模块，必须基于相同 libc 族系；严禁将 Alpine/musl 模块复制至 Debian/glibc 环境。

### Go (如 baihu-panel, lucky)
- 强制使用 `CGO_ENABLED=0` 生成纯静态二进制；跨 stage 复制无需依赖任何宿主动态链接库。
- 构建时增加重试与代理回退，防范海外网络模块拉取中断。

### Java (如 alist-tvbox, alist-tvbox-standalone)
- Spring Boot `additional-location` 遇到不存在的路径会静默忽略；必须在 `00-init.sh` 中提前 `mkdir -p` 对应配置目录。

## 上游路径适配规范矩阵

| 加载项 | 上游原生路径 | 规范适配方案 (零软链 Direct Mount) |
|---|---|---|
| baihu-panel | `/app/data` | `app_config -> /app/data` 原生直挂，彻底消除 SQLite `rename()` 软链解绑 |
| uptime-kuma | `/opt/uptime-kuma/data` | `app_config -> /opt/uptime-kuma/data` 原生直挂，直通 `kuma.db` 与静态文件 |
| lucky | `/goodluck` | `app_config -> /goodluck` 原生工作目录直挂，直通 `lucky.conf` |
| qinglong | `/ql/data` | `app_config -> /ql/data` 原生持久目录直挂，避免全量软链覆盖 |
| qdtoday | `/usr/src/app/config` | `app_config -> /usr/src/app/config` 原生直挂，直通 `database.db` |
| filebrowser-quantum | `/config` | `app_config -> /config` 原生直挂；浏览目录使用 `share -> /share` |
| cliproxyapi | `/config` | `app_config -> /config` 原生直挂，存放 `config.yaml` 与 OAuth 凭据 |
| cliproxyapi-cpamp | `/config` | `app_config -> /config` 原生直挂，存放代理配置与 `cpamp.db` |
| mcphub | `/app/data` | `app_config -> /app/data` 原生直挂，存放 MCP 注册表与服务清单 |
| alist-tvbox | `/config` | `app_config -> /config` 原生 `-Datv.data.dir` 直挂；`/index` 挂载私有卷 `/data/index` 避开备份 |
| alist-tvbox-standalone | `/config` | `app_config -> /config` 纯 Java 原生 `-Datv.data.dir` 直挂，纯物理路径零软链 |
| trawl | `/app/data` | `app_config -> /app/data` 原生直挂，存放抓取规则 |
| flaresolverr | *(无状态)* | 会话内存维持，无需配置持久化，零膨胀 |

## S6 进程监督约束 (S6-rc v3 架构规范)
- **声明式依赖拓扑**：所有业务 longrun 服务必须创建 `dependencies.d/legacy-cont-init`，并在 `user/contents.d/<slug>` 中注册；S6 引擎原生保证 `cont-init.d` 运行结束前主服务物理挂起，彻底废弃 `stage2_hook.sh` 与自旋循环。
- **纯前台阻塞主进程**：S6 longrun `run` 脚本必须以 `exec` 挂载业务进程（如 `exec /usr/local/bin/app ...`），严禁将主进程扔入后台（`&`），确保 S6 精准捕获退出信号。
- **S6 原生退出钩子与熔断阻断**：所有 S6 longrun 服务必须配套提供 `./finish` 脚本；捕获非零退出码并以滑动时间窗口（60s）维护内存态崩溃计数；连续失败达到阈值（5次）时，主服务必须将真实非零退出码写入 `/run/s6-linux-init-container-results/exitcode` 并调用 `/run/s6/basedir/bin/halt` 终止整个容器（再辅以 `s6-svc -d .` 与 `exit 125` 兜底），避免容器带着挂死的子服务继续滞留 `STARTING` / `UNHEALTHY` 状态（当 `HEALTHCHECK` 窗口长于 Supervisor `STARTUP_TIMEOUT=120s` 时会绕过 HA Supervisor 的 5 次看门狗熔断，导致容器无限循环重启）。非关键伴生守护服务（如 `atv-sync`、`workbuddy2api-hub-updater`）仅执行 `s6-svc -d .` + `exit 125` 下线自身，不中断主容器生命周期。
- **容器层执行权限固化**：在 Dockerfile 执行 `COPY rootfs /` 后，必须紧跟 `RUN chmod a+x /etc/cont-init.d/*.sh /etc/s6-overlay/s6-rc.d/*/run /etc/s6-overlay/s6-rc.d/*/finish`。

## Chromium 容器约束
- 仅在文档明确要求 Chromium 运行依赖时才授予 `SYS_ADMIN` 或 `IPC_LOCK` 特权。
- Chromium 140+ 包装脚本包含 Bash 特有条件判断时，入口必须强制使用 `/bin/bash` 解释执行。

## 数据持久化与路径映射 (Object Map 规范)
- `/data/` 为 Supervisor 挂载的每个加载项独立私有持久卷（宿主 `/usr/share/hassio/addons/data/<slug>/`），不纳入普通备份，适宜存放非关键缓存与索引。
- **全新 Map 容器对象化语法**：`config.yaml` 必须采用对象语法（`type: app_config, path: <upstream_path>`；注：旧称 `addon_config` 已被 Supervisor 弃用），由 Supervisor 将宿主独立配置目录（`/mnt/data/supervisor/addon_configs/<slug>/`，HAOS 终端为 `/homeassistant/addon_configs/<slug>/`）直接原子绑定至上游应用的原生路径。
- **read_only 默认只读陷阱**：Supervisor Schema 中 `read_only` 缺省默认为 `true`；若漏配 `read_only: false`，应用写入数据库时会遭遇 `Read-only file system` 或 SQLite 挂死，排查时优先复核映射声明。
- **零软链铁律**：严禁在 `00-init.sh` 中使用 `rm -rf <path> && ln -s ...` 模拟运行目录，杜绝 Node.js/Go/Python/SQLite 在原子写入（`rename`）时的解绑断链故障。
- **存量历史自愈探测与平滑迁移**：在 `map` 中声明挂载 `type: homeassistant_config, path: /legacy_ha`；`00-init.sh` 仅在目标原生目录为空且 `/legacy_ha/<slug>` 存在存量数据时执行一次性迁移（`cp -a /legacy_ha/<slug>/. <upstream_path>/`），并写入 `.migrated_from_legacy` 标记。
- **严禁提前清理旧数据**：迁移暂存后，必须等 S6 守护确认服务端口/健康检查完全就绪，方可安全延时清理旧数据，防止启动失败导致不可逆损坏。
- **声明式初始化屏障**：依赖 S6-rc 的 `dependencies.d/legacy-cont-init` 机制实现拓扑级天然串行，无需任何临时标记文件或锁机制。
