### 3.5.0.21 (2027-01-02)

底包更新至 22.1.1，无功能变更

---

### 3.5.0.20 (2027-01-02)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 3.5.0-build.19 (2027-01-01)

底包更新至 22.1.0，无功能变更

---

### 3.5.0-build.18 (2026-12-30)

底包更新至 22.0.1，无功能变更

---

### 3.5.0-build.17 (2026-12-18)

底包更新至 22.0.0，无功能变更

---

### 3.5.0-build.16 (2026-12-17)

rootfs 维护
- fix(workbuddy2api-hub,s6): adapt v2.7.7 layout/gateway and halt container on S6 permanent failure

---

### 3.5.0-build.15 (2026-12-07)

Dockerfile 维护
- refactor: migrate lucky, filebrowser-quantum, workbuddy2api-hub, and baihu-panel to Alpine base:21.1.1

---

### 3.5.0-build.14 (2026-11-27)

底包更新至 9.6.0，无功能变更

---

### 3.5.0-build.13 (2026-11-18)

CI 工作流维护
- feat(ci,addons): unify OCI/GHCR metadata & Action Summary, update workbuddy2api-hub repo & a2api patch [skip-rebuild]

---

### 3.5.0-build.12 (2026-11-17)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 3.5.0-build.11 (2026-11-16)

Dockerfile 维护
- feat(healthcheck,skills): 全量标准化 Healthcheck 规约体系与智能体部署时序推导引擎

---

### 3.5.0-build.10 (2026-11-16)

Dockerfile + rootfs 维护
- feat(s6): standardize S6-rc v3 architecture, decouple alist-tvbox services, and eliminate startup race conditions
- chore(icons): 等价重构 7 个插件图标至 256x256 视网膜高清透明规范

---

### 3.5.0-build.9 (2026-11-13)

Dockerfile + rootfs 维护
- feat(s6): 全量引入 S6 原生 finish 退出钩子与熔断机制，修复 cliproxyapi 启动死循环
- docs: unify README layout and align real configs across all addons
- docs: 同步全仓 v3 map 原生路径说明与 CI 防滚木契约

---

### 3.5.0-build.8 (2026-11-09)

rootfs 维护
- refactor: 全量升级 v3 map 对象化映射架构与零软链重构，修复 README 下载量徽章

---

### 3.5.0-build.7 (2026-11-09)

rootfs 维护
- fix(s6): 为 baihu-panel 等 6 个插件补齐初始化等待锁消除启动竞态

---

### 3.5.0-build.6 (2026-11-09)

rootfs 维护
- feat(migration,healthcheck): 引入一次性迁移延迟清理状态机与双轨精准探活机制
- refactor(storage): 适配 HA 新版 addon_config 存储隔离架构并重构 map 权限矩阵

---

### 3.5.0-build.5 (2026-11-09)

CI 工作流维护
- chore(changelog): 全面规范全插件更新日志格式并为 Release 流水线注入语法自愈沙盒 [skip-rebuild]

---

### 3.5.0-build.4 (2026-11-08)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 3.5.0-build.3 (2026-11-05)

底包更新至 9.5.2，无功能变更

---

### 3.5.0-build.2 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 3.5.0-build.1 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 3.5.0 (2026-10-29)

2026-10-26 · v3.5.0
1. 修复 Docker 管理和群晖插件适配的已知问题。
2. 网络唤醒新增分组管理，支持通过 SSH 控制设备、检测状态。
3. Cloudflared 更新至 2026.10.4。
4. 修复群晖套件已知问题
重申一下：
Lucky 是我维护的个人自用小工具，精力有限，合理的建议会听取但也不代表能满足所有人的喜好，AI再厉害Lucky也成为不了所谓安全网关，网络安全形势越来越严峻，希望大家多留个心，多了解一些防护知识。
请把 Lucky 保存的所有信息，都视为系统被攻破或文件泄露后可能被获取。 一旦系统被入侵，或配置、备份文件泄露，请按全部信息可能已泄露处理：更换所有已保存的密码，以及其他服务中复用的密码；撤销或重置相关令牌、密钥。
不同账号、网站和设备尽量各用各的强密码，别一套密码到处用。建议使用密码管理器并开启双因素验证（2FA），不同账号也不要共用同一份 2FA 密钥。
如有遗漏遇到新问题，欢迎继续反馈。
Docker 镜像已更新，群晖 DSM 6.x / 7.x SPK 安装包已提供下载。
群晖软件源：
- release.66666.host/spk
- lucky666.cn/spk
v3.5.0 下载：
- release.66666.host/v3.5.0
- lucky666.cn/release/v3.5.0

---

### 2.27.2-build.34 (2026-10-22)

底包更新至 9.5.1，无功能变更

---

### 2.27.2-build.33 (2026-10-10)

CI 变更
- fix(ci): 修复 CHANGELOG 采集到无关历史提交并清理既有噪音

---

### 2.27.2-build.32 (2026-10-10)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.27.2-build.30 (2026-09-27)

底包更新至 9.5.0，无功能变更

---

### 2.27.2-build.29 (2026-08-18)

底包更新至 9.4.0，无功能变更

---

### 2.27.2-build.26 (2026-07-25)

CI 工作流变更
无提交信息

---

### 2.27.2-build.25 (2026-07-25)

CI 工作流变更
无提交信息

---

### 2.27.2-build.24 (2026-07-25)

CI 工作流变更
无提交信息

---

### 2.27.2-build.23 (2026-07-25)

rootfs 脚本/配置变更
无提交信息

---

### 2.27.2-build.22 (2026-07-24)

CI 工作流变更
无提交信息

---

### 2.27.2-build.21 (2026-07-24)

CI 工作流变更
fix(baihu): add BH_SERVER_URL_PREFIX for Ingress support; fix(ci): config/version.yaml changes no longer trigger rebuild

---

### 2.27.2-build.20 (2026-07-24)

CI 工作流变更
fix(ci): show per-architecture compressed size using regctl in build summary

---

### 2.27.2-build.19 (2026-07-24)

CI 工作流变更
fix(ci): list built architectures in summary using jq from raw manifest

---

### 2.27.2-build.18 (2026-07-24)

CI 工作流变更
fix(ci): summary uses always() + remove imagetools; all healthchecks add -o /dev/null

---

### 2.27.2-build.17 (2026-07-24)

Dockerfile 变更
feat: ja3 curl-impersonate + pycurl-ja3 + sign labels

---

### 2.27.2-build.16 (2026-07-24)

CI 工作流变更
fix(ci): 过滤 bot 提交避免 CI 自触发 config.yaml 循环重建

---

### 2.27.2-build.15 (2026-07-24)

CI 工作流变更
fix(ci): file_sha 在 commit 后更新，避免 CI 自触发的 config.yaml 循环重建

---

### 2.27.2-build.14 (2026-07-23)

config.yaml/version.yaml 变更
build(qdtoday): Dockerfile 变更 → 20250803-build.14

---

### 2.27.2-build.13 (2026-07-23)

CI 工作流变更
fix(s6): stage2_hook 后台轮询等待 legacy-services 就绪

---

### 2.27.2-build.12 (2026-07-23)

Dockerfile 变更
feat: S6_STAGE2_HOOK for all S6 addons

---

### 2.27.2-build.11 (2026-07-23)

config.yaml/version.yaml 变更
build(filebrowser-quantum): CI 工作流变更 → 1.5.0-stable-build.8

---

### 2.27.2-build.10 (2026-07-23)

CI 工作流变更
fix(s6): cont-init 末尾 rm down 文件，修复 legacy-services 不自动启动

---

### 2.27.2-build.9 (2026-07-23)

CI 工作流变更\nMerge branch 'main' of https://github.com/solarflows/HomeAssistant-Addons

---

### 2026-07-23 - rootfs 脚本/配置变更: fix(s6): run 脚本添加 SIGTERM trap，防止停止时产生孤儿进程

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
