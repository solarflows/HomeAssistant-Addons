### 20261206.6 (2027-01-02)

底包更新至 22.1.1，无功能变更

---

### 20261206.5 (2027-01-02)

底包更新至 22.1.0，无功能变更

---

### 20261206-build.4 (2027-01-01)

底包更新至 22.0.1，无功能变更

---

### 20261206-build.3 (2026-12-18)

底包更新至 22.0.0，无功能变更

---

### 20261206-build.2 (2026-12-17)

Dockerfile 维护
- fix(qdtoday): align opencv-python-headless pin with ddddocr wheelhouse
- fix(workbuddy2api-hub,s6): adapt v2.7.7 layout/gateway and halt container on S6 permanent failure

---

### 20261206-build.1 (2026-12-07)

Dockerfile 维护
- fix(qdtoday): drop redundant openssl-dev/curl-dev to avoid Alpine libcrypto3 world pin conflict
- refactor: document base boundaries, restore baihu-panel to debian-base, and migrate qdtoday to homogeneous Alpine wheelhouse build

---

### 20261206 (2026-12-06)

### Features

1. Feature(request): 🚀 新增 `CURL_IMPERSONATE_TARGET`, ja3 / ja3-lite 系列镜像可显式启用浏览器 TLS 指纹伪装; 目标不可用时降级为不伪装并告警

### Changed

1. Change(depends): ⬆️ pycurl 基座升至 2.0.6 并在 `pyproject.toml` 显式声明 cryptography 依赖; Python 依赖升级 15 项

### Fixed

1. Bugfix(startup): 🐛 `run.py` 在当前解释器缺依赖而服务目录的 `.venv` 可用时, 切换到 `.venv` 的解释器重新执行, 修复沿用旧环境变量的容器启动失败
2. Bugfix(image): 🐛 arm/v6 按目标架构强制源码编译含扩展模块的依赖, 不再沿用 QEMU 默认 CPU 解析出的 armv7l 轮子, 修复 Raspberry Pi Zero W 上启动即段错误 (issue #646)
3. Bugfix(password_hash): 🐛 about 页移除 Python 3.13 起不可用的 blowfish / ident 说明, 缺少 passlib 后端时给出可读提示而非裸 `MissingBackendError`
4. Bugfix(task): 🐛 批量操作接口缺少 `taskids` 或 `func` 时返回失败页, 不再因异常分支引用未赋值的循环变量以 500 结束

### Security

1. Security(auth): 🔒 任务、模板与推送配置接口此前只校验登录状态, 现按对象归属校验, 仅本人或管理员可操作; 批量操作含非本人对象时整批回滚; 新增 `tests/test_ownership.py` 覆盖本人 / 他人 / 管理员 / 匿名四种身份
2. Security(net): 🔒 模板执行按主体限定范围: 匿名仅可运行库中公开模板, `/har/test` 需登录, `/util/dddd/*` 不再由服务端下载图片; 新增统一出站策略, 按主体与解析后的 IP 判定目标并把连接锁定到已校验地址, 覆盖 pycurl / aiohttp / 代理通道, 云元数据地址对任何主体默认拒绝; 新增 `QD_EGRESS_*` 配置项与部署文档说明

---

### 20261108-build.16 (2026-11-18)

CI 工作流维护
- feat(ci,addons): unify OCI/GHCR metadata & Action Summary, update workbuddy2api-hub repo & a2api patch [skip-rebuild]

---

### 20261108-build.15 (2026-11-18)

Dockerfile + patches 维护
- refactor(patches): centralize apply-patches.sh via build-contexts and auto-map /src/<repo> [skip-rebuild]

---

### 20261108-build.14 (2026-11-17)

CI 工作流维护
- feat: unify build-time hot-patching architecture and dockerfile partitioning

---

### 20261108-build.13 (2026-11-16)

Dockerfile 维护
- feat(healthcheck,skills): 全量标准化 Healthcheck 规约体系与智能体部署时序推导引擎

---

### 20261108-build.12 (2026-11-16)

Dockerfile + rootfs 维护
- feat(s6): standardize S6-rc v3 architecture, decouple alist-tvbox services, and eliminate startup race conditions

---

### 20261108-build.11 (2026-11-16)

rootfs 维护
- fix(alist-tvbox): sanitize bashio config null returns and prevent httpd bind conflict

---

### 20261108-build.10 (2026-11-16)

rootfs 维护
- fix(addons): resolve upstream runtime parameter discrepancies and configuration faults

---

### 20261108-build.9 (2026-11-15)

rootfs 维护
- refactor(addons): complete repository-wide config streamlining, zero-option TZ, and entrypoint timezone fallback
- chore(icons): 等价重构 7 个插件图标至 256x256 视网膜高清透明规范

---

### 20261108-build.8 (2026-11-13)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 20261108-build.7 (2026-11-13)

Dockerfile + rootfs 维护
- feat(s6): 全量引入 S6 原生 finish 退出钩子与熔断机制，修复 cliproxyapi 启动死循环
- docs: unify README layout and align real configs across all addons
- docs: 同步全仓 v3 map 原生路径说明与 CI 防滚木契约

---

### 20261108-build.6 (2026-11-09)

rootfs 维护
- refactor: 全量升级 v3 map 对象化映射架构与零软链重构，修复 README 下载量徽章

---

### 20261108-build.5 (2026-11-09)

rootfs 维护
- fix(s6): 为 baihu-panel 等 6 个插件补齐初始化等待锁消除启动竞态

---

### 20261108-build.4 (2026-11-09)

rootfs 维护
- feat(migration,healthcheck): 引入一次性迁移延迟清理状态机与双轨精准探活机制
- refactor(storage): 适配 HA 新版 addon_config 存储隔离架构并重构 map 权限矩阵

---

### 20261108-build.3 (2026-11-09)

CI 工作流维护
- chore(changelog): 全面规范全插件更新日志格式并为 Release 流水线注入语法自愈沙盒 [skip-rebuild]

---

### 20261108-build.2 (2026-11-08)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 20261108-build.1 (2026-11-08)

Dockerfile 变更
- fix(qdtoday): compile pycurl from source and add DNS_SERVERS error handling to resolve CURLE_UNKNOWN_OPTION (48)
- fix(ci): 补齐 qdtoday 20261108 CHANGELOG、优化抓取源并加固 summary 汇报 [skip-rebuild]

---

### 20261108 (2026-11-08)

### Features

1. Feature(push): 🚀 新增 WxPusher 极简模式推送支持, 降低推送配置门槛 (#632)
2. Feature(update): 🚀 `-v` 支持指定 tag / commit / 分支切换代码; 网络访问点支持镜像源参数
3. Feature(update): 🚀 依赖按 libc 形态分流安装, 版本未变时跳过下载与安装, 解释器版本不足时自动补齐; `update.sh` 在容器外也可自行安装依赖
4. Feature(tools): 🛠️ 新增离线密钥轮换工具, 支持 SQLite 与 MySQL
5. Feature(image): 🐳 新增 `Dockerfile.ja3-lite` 变体, 四条镜像线统一骨架
6. Feature(compliance): 📄 镜像内随附第三方许可证文书; FOSSA 改用 CLI 上传, 一个项目覆盖 Python 层与随包原生库
7. Feature(update): 🚀 声明 `<服务目录>/.venv` 虚拟环境并支持 PATH 优先级提升（默认临时生效, `QD_VENV_PERSIST=1` 可持久化）; 支持 `QD_HOME` 指定服务目录

### Changed

1. Change(depends): 📦 依赖管理迁移到 `pyproject.toml` + `uv.lock`, 依赖安装到 `.venv`; 移除 Pipfile / Pipfile.lock / requirements.txt
2. Change(image): 🏗️ 镜像基座改为纯 Alpine + wheelhouse, 去掉构建时 clone, 依赖来源改为显式契约
3. Change(ci): 🛠️ 多架构构建流程重构, 新增构建计划 / 清单组装 / 标签分配脚本、冒烟闸门与派生 Dockerfile 一致性校验
4. Change(depends): ⬆️ 前后端依赖升级并清理失效依赖与旧构建工具; 节日致贺文案按法定口径调整
5. Docs: 📚 补充镜像标签说明、裸 Alpine 部署、密钥轮换用法、GitHub 加速源与许可声明索引; 修正 python-version badge 与 README 许可段

### Fixed

1. Bugfix(db): 🐛 修复公共模板在 MySQL 下因字段存储上限导致的更新失败
2. Bugfix(ghcr): 🐛 修复多架构发布中标签互相覆盖与清单清理引起的空壳标签 (issue #642), 发布校验同时覆盖清单完整性
3. Bugfix(update): 🐛 修复容器内热更新失效, 以及 glibc 分支、代码包路径、venv 判定、依赖安装回退等边界问题
4. Bugfix(ci): 🐛 修复 push 事件的平台判定、构建输出传递、checkout 缺失与标签分配条件
5. Bugfix(tools): 🐛 修复密钥轮换工具在 SQLite 备份路径与调用方式上的问题
6. Bugfix(fossa): 🐛 FOSSA CLI 安装位置改为按 PATH 解析
7. Bugfix(update): 🐛 修复 BSD / macOS 平台兼容（readlink、getopt、sed -i、mktemp）, 主流程收进 `main()` 避免脚本自更新时执行错位, 更新失败不再返回成功退出码

### Security

1. Security(config): 🔒 会话签名密钥改用 `COOKIE_SIGN_SECRET` 显式配置, 未配置时每次启动随机生成 (`COOKIE_SECRET` 已弃用); `AES_KEY` 变更须先通过 `tools/rotate_aes_key.py` 迁移存量数据, 可用 `AES_KEY_STRICT` 启用严格校验
2. Security(safe_eval): 🔒 收紧模板表达式求值的操作码与可用模块白名单, 适配 Python 3.12~3.14 的字节码变更并补充回归测试
3. Security(web): 🔒 `qs` 升级至 `^6.16.2`（锁定 6.17.1）并同步重新打包随仓库提交的 webpack bundle, 修复该依赖的已知安全问题; 前端依赖补充 `pnpm.overrides` 约束并清理失效依赖
4. Security(deploy): 🔒 清理部署链路中不再使用的凭据与镜像内多余组件, 修正容器内热更新失效

---

### 20250803-build.52 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 20250803-build.51 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 20250803-build.50 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 20250803-build.49 (2026-10-10)

CI 变更
- fix(ci): 修复 CHANGELOG 采集到无关历史提交并清理既有噪音

---

### 20250803-build.48 (2026-10-10)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 20250803-build.44 (2026-07-25)

CI 工作流变更
无提交信息

---

### 20250803-build.43 (2026-07-25)

CI 工作流变更
无提交信息

---

### 20250803-build.42 (2026-07-25)

CI 工作流变更
无提交信息

---

### 20250803-build.41 (2026-07-25)

rootfs 脚本/配置变更
无提交信息

---

### 20250803-build.40 (2026-07-25)

rootfs 脚本/配置变更
无提交信息

---

### 20250803-build.39 (2026-07-24)

rootfs 脚本/配置变更
无提交信息

---

### 20250803-build.38 (2026-07-24)

rootfs 脚本/配置变更
无提交信息

---

### 20250803-build.37 (2026-07-24)

CI 工作流变更
无提交信息

---

### 20250803-build.36 (2026-07-24)

Dockerfile 变更
Merge branch 'main' of https://github.com/solarflows/HomeAssistant-Addons

---

### 20250803-build.35 (2026-07-24)

Dockerfile 变更
fix(qdtoday): use find to locate actual dist-packages path — no sysconfig scheme assumptions

---

### 20250803-build.34 (2026-07-24)

Dockerfile 变更
fix(qdtoday): use sysconfig scheme vars to compute correct /usr/local purelib path

---

### 20250803-build.33 (2026-07-24)

Dockerfile 变更
fix(qdtoday): .pth file in system dist-packages (guaranteed on sys.path), no glob/symlink/PYTHONPATH

---

### 20250803-build.32 (2026-07-24)

Dockerfile 变更
fix(qdtoday): use --target /opt/qd-deps + PYTHONPATH to avoid Debian dist-packages path issue entirely

---

### 20250803-build.31 (2026-07-24)

CI 工作流变更
fix(baihu): add BH_SERVER_URL_PREFIX for Ingress support; fix(ci): config/version.yaml changes no longer trigger rebuild

---

### 20250803-build.30 (2026-07-24)

Dockerfile 变更
fix(qdtoday): remove obsolete site-packages→dist-packages bridge — no longer needed with same-base builder

---

### 20250803-build.29 (2026-07-24)

CI 工作流变更
fix(ci): summary uses always() + remove imagetools; all healthchecks add -o /dev/null

---

### 20250803-build.28 (2026-07-24)

Dockerfile 变更
fix(qdtoday): skip pycurl in builder stage, compile only at runtime to avoid libcurl ABI mismatch

---

### 20250803-build.27 (2026-07-24)

Dockerfile 变更
build(uptime-kuma): Dockerfile 变更 → 2.4.0-build.16

---

### 20250803-build.26 (2026-07-24)

Dockerfile 变更
fix(qdtoday): force rebuild pycurl against runtime libcurl to fix CURLE_UNKNOWN_OPTION (48)

---

### 20250803-build.25 (2026-07-24)

Dockerfile 变更
fix(qdtoday): pycurl 用系统 libcurl4 编译 — 去掉全自编译链

---

### 20250803-build.24 (2026-07-24)

Dockerfile 变更
fix(qdtoday): 移除 apt curl + 强制 purge libcurl4/3-gnutls，消除 libcurl 冲突

---

### 20250803-build.23 (2026-07-24)

Dockerfile 变更
revert(qdtoday): ja3 → main 方案 (quictls openssl + curl 8.6.0 + pycurl)

---

### 20250803-build.22 (2026-07-24)

Dockerfile 变更
build(qdtoday): Dockerfile 变更 → 20250803-build.21

---

### 20250803-build.21 (2026-07-24)

Dockerfile 变更
fix(qdtoday): pycurl 编译需要 python3-dev (Python.h 头文件)

---

### 20250803-build.20 (2026-07-24)

Dockerfile 变更
fix(qdtoday): libcurl4 和 -dev 合并到同一个 apt-get update，消除版本漂移

---

### 20250803-build.19 (2026-07-24)

Dockerfile 变更
fix(qdtoday): pycurl 移到运行时编译，链接到实际 libcurl4

---

### 20250803-build.18 (2026-07-24)

Dockerfile 变更
fix(qdtoday): 移除 Ingress 改回外部端口访问 + 精简 TO_BOOL 补丁

---

### 20250803-build.17 (2026-07-24)

CI 工作流变更
fix(ci): 过滤 bot 提交避免 CI 自触发 config.yaml 循环重建

---

### 20250803-build.16 (2026-07-24)

CI 工作流变更
fix(ci): file_sha 在 commit 后更新，避免 CI 自触发的 config.yaml 循环重建

---

### 20250803-build.15 (2026-07-23)

Dockerfile 变更
build(qdtoday): Dockerfile 变更 → 20250803-build.14

---

### 20250803-build.14 (2026-07-23)

Dockerfile 变更
fix(qdtoday): safe_eval 补丁 — 添加 Python 3.12+ 新增的 TO_BOOL opcode

---

### 20250803-build.13 (2026-07-23)

CI 工作流变更
fix(s6): stage2_hook 后台轮询等待 legacy-services 就绪

---

### 20250803-build.12 (2026-07-23)

Dockerfile 变更
feat: S6_STAGE2_HOOK for all S6 addons

---

### 20250803-build.11 (2026-07-23)

config.yaml/version.yaml 变更
build(filebrowser-quantum): CI 工作流变更 → 1.5.0-stable-build.8

---

### 20250803-build.10 (2026-07-23)

CI 工作流变更
fix(s6): cont-init 末尾 rm down 文件，修复 legacy-services 不自动启动

---

### 20250803-build.9 (2026-07-23)

CI 工作流变更\nMerge branch 'main' of https://github.com/solarflows/HomeAssistant-Addons

---

### 2026-07-23 - Dockerfile 变更: fix(s6): run 脚本添加 SIGTERM trap，防止停止时产生孤儿进程

---

### 2026-07-23 - config.yaml/version.yaml 变更: build(lucky): CI 工作流变更 → 2.27.2-build.6

---

### 2026-07-23 - CI 工作流变更: docs(skills): ha-addon-conventions 精简为英文核心模式 (220→110行)

---

### 2026-07-23 - fix(ci): 三处增强保证 rootfs/workflow 变更触发构建

---

### 2026-07-23 - 手动触发强制重建

---

### 2026-07-23 - Merge branch 'main' of https://github.com/solarflows/HomeAssistant-Addons

---

### 2026-07-23 - 手动触发强制重建

---

### 2026-07-22 - 底包更新至 v9.3.0，无功能变更

---

### 2026-07-22 - 底包更新至 v9.3.0，无功能变更
