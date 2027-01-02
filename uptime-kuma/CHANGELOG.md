### 2.5.14.3 (2027-01-02)

底包更新至 9.7.1，无功能变更

---

### 2.5.14.2 (2027-01-02)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.5.14-build.1 (2027-01-01)

底包更新至 9.7.0，无功能变更

---

### 2.5.14 (2026-12-30)

### 🐞 Bug Fixes
- #8366 fix(2.5.X): Backport upsert fix from #8030 

### ⬆️ Security Fixes
- #8421 #8364 #8343 #8309 chore: Update dependencies 
- [Mainly for Rootless Docker user] Fix upstream issue - root escape (details: https://wakefield.co/research/glibc-local-privilege-escalation)

---

### 2.5.13-build.1 (2026-12-17)

rootfs 维护
- fix(workbuddy2api-hub,s6): adapt v2.7.7 layout/gateway and halt container on S6 permanent failure

---

### 2.5.13 (2026-12-01)

### 🐞 Bug Fixes
- #8070 fix: correct SNMPv3 session and username persistence (Thanks @PSBsrl)

### ⬆️ Security Fixes
- #8293 #8226 #8201 chore: Update dependencies 
- [Docker] Update Chromium to reject the eMudhra cert (Mainly affected real browser monitors)

---

### 2.5.12-build.3 (2026-11-27)

底包更新至 9.6.0，无功能变更

---

### 2.5.12-build.2 (2026-11-18)

CI 工作流维护
- feat(ci,addons): unify OCI/GHCR metadata & Action Summary, update workbuddy2api-hub repo & a2api patch [skip-rebuild]

---

### 2.5.12-build.1 (2026-11-18)

Dockerfile + patches 维护
- refactor(patches): centralize apply-patches.sh via build-contexts and auto-map /src/<repo> [skip-rebuild]

---

### 2.5.12 (2026-11-17)

### ⬆️ Security Fixes
- #8187 fix: sandbox a dangerous library 
- #8167 chore: Update dependencies

---

### 2.5.11-build.4 (2026-11-17)

CI 工作流维护
- feat: unify build-time hot-patching architecture and dockerfile partitioning

---

### 2.5.11-build.3 (2026-11-16)

Dockerfile 维护
- feat(healthcheck,skills): 全量标准化 Healthcheck 规约体系与智能体部署时序推导引擎

---

### 2.5.11-build.2 (2026-11-16)

Dockerfile + rootfs 维护
- feat(s6): standardize S6-rc v3 architecture, decouple alist-tvbox services, and eliminate startup race conditions

---

### 2.5.11-build.1 (2026-11-13)

Dockerfile + rootfs 维护
- feat(s6): 全量引入 S6 原生 finish 退出钩子与熔断机制，修复 cliproxyapi 启动死循环
- docs: unify README layout and align real configs across all addons

---

### 2.5.11 (2026-11-12)

### ⬆️ Security Fixes
- #8094 chore: Update dependencies 
- GHSA-437w-j82f-9vjh fix: [Admin Only] RCE via an upstream package (Details will be revealed after 7 days) (Thanks @Tomer-PL)

---

### 2.5.10 (2026-11-12)

### 🐞 Bug Fixes

- #8138 fix: reset password for embedded MariaDB 

### ⬆️ Security Fixes

- [Docker] Update Node.js to 22.23.5 - Upstream high severity issues could possibly affect Uptime Kuma (Read more: https://nodejs.org/en/blog/vulnerability/november-2026-security-releases)

PS: For non-Docker, you should update your Node.js to the patched version too.

---

### 2.5.9-build.13 (2026-11-11)

rootfs 维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.5.9-build.12 (2026-11-10)

rootfs 维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.5.9-build.11 (2026-11-10)

rootfs 维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.5.9-build.10 (2026-11-10)

rootfs 维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.5.9-build.9 (2026-11-09)

rootfs 维护
- fix(migration): 为 uptime-kuma、qinglong 及 baihu-panel 补充过渡期 data 子目录存量平铺自愈

---

### 2.5.9-build.8 (2026-11-09)

rootfs 维护
- refactor: 全量升级 v3 map 对象化映射架构与零软链重构，修复 README 下载量徽章

---

### 2.5.9-build.7 (2026-11-09)

rootfs 维护
- fix(s6): 为 baihu-panel 等 6 个插件补齐初始化等待锁消除启动竞态

---

### 2.5.9-build.6 (2026-11-09)

rootfs 维护
- feat(migration,healthcheck): 引入一次性迁移延迟清理状态机与双轨精准探活机制
- refactor(storage): 适配 HA 新版 addon_config 存储隔离架构并重构 map 权限矩阵

---

### 2.5.9-build.5 (2026-11-09)

CI 工作流维护
- chore(changelog): 全面规范全插件更新日志格式并为 Release 流水线注入语法自愈沙盒 [skip-rebuild]

---

### 2.5.9-build.4 (2026-11-08)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.5.9-build.3 (2026-11-05)

底包更新至 9.5.2，无功能变更

---

### 2.5.9-build.2 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.5.9-build.1 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.5.9 (2026-10-31)

### 🐞 Bug Fixes

- #8082 fix: runtime timeout fallback used milliseconds for a seconds field 
- #8081 fix: reset push monitor retries from the last stored heartbeat 
- #8079 fix: remove duplicated refresh timer on status page 
- #8064 fix: display recurring maintenance in its configured timezone (Thanks @kuxiaowo)

### ⬆️ Security Fixes

- GHSA-86ch-2247-gr56 fix: RSS cache poisoning (Thanks @the-arma-of-owl)
- #8080 chore: drop outdated apicache, migrate to http-cache-semantics (related to the above issue)
- #8050 chore: Update dependencies

---

### 2.5.8 (2026-10-26)

### 🐞 Bug Fixes
- #8049 fix: Docker verification check sometimes not catching invalid responses (2.5.X backport) (Thanks @Abestanis)
- #8038 fix: add `next-slim-rootless` docker tag
- #8028 fix: drop TLS support from the TCP Port monitor (It never worked as expected and very buggy, all existing monitors will become normal TCP monitors)

### ⬆️ Security Fixes

- GHSA-v2p3-6f5h-6hhf [Admin Only] RCE (Thanks @Sami111-Afk) (Open a help issue to ask to reveal it after 7 days, in case i forget to)

### Others
- #8037 revert: hide/show password toggle in login page (#7672) (Because the height is inconsistent)

---

### 2.5.7 (2026-10-23)

### 🐞 Bug Fixes
- #7989 fix: retries ignored by TCP Port monitor with SSL/STARTTLS

### ⬆️ Security Fixes
- [Docker] Images bumped to Node.js 22.23.4, now it rejects the leaked eMudhra 384 bit CA: `00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:00:04`. (Thanks @veteranbv)

---

### 2.5.6-build.4 (2026-10-22)

底包更新至 9.5.1，无功能变更

---

### 2.5.6-build.3 (2026-10-10)

CI 变更
- fix(ci): 修复 CHANGELOG 采集到无关历史提交并清理既有噪音
- feat(addons): 为 6 个 addon 补充图标

---

### 2.5.6-build.2 (2026-10-10)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.5.6 (2026-10-09)

### 🐞 Bug Fixes
- #7886 fix: use UptimeCalculator for avg-response badge endpoint 

### ⬆️ Security Fixes
- #7858 chore: Update dependencies

---

### 2.5.5-build.1 (2026-09-27)

底包更新至 9.5.0，无功能变更

---

### 2.5.5 (2026-09-16)

### 🐞 Bug Fixes
- #7848 fix: Memory leak from tcp monitor

---

### 2.5.4 (2026-09-11)

### 🆕 New Features
- #7801 feat(notification): add Signalgrid as notification provider (Thanks @signalgridco)
- #7740 feat: add Notify! notification provider (Thanks @simplytoast1)
- #7719 feat: add Amoot SMS notification provider (Thanks @sina3sd)
- #7637 fix: omit content headers from cached 304 responses (Thanks @cyphercodes)
- #7034 feat: add SFTP monitor type with password and private key authentication (Thanks @eXtgmA)

### 💇‍♀️ Improvements
- #7672 feat(auth): hide/show password toggle in login page (Thanks @kilian-nagel)

### 🐞 Bug Fixes
- #7820 fix(real-browser): always close browser context (Thanks @EmptyPerson)
- #7787 fix: iOS PWA icon has black background (Thanks @konstantintutsch)
- #7739 fix: the two ping timeout ceilings were swapped in the monitor form (Thanks @evnchn)
- #7718 fix:  move afterCreate to initial mariadb pool config (Thanks @otbutz)
- #7690 fix: accepted status codes custom range discarded on tag creation (Thanks @AmanUllah687)

### ⬆️ Security Fixes
- #7838 fix: bump jsonata to 2.2.2 (CVE-2026-77415) (Thanks @Fierygit @cursoragent)
- GHSA-wf2j-5mc7-5c4w DoS weakness

### 🦎 Translation Contributions
- #7812 #7757 chore: Translations Update from Weblate (Thanks @12LuA @aindriu80 @Aluisio @AnnAngela @AntonPalmqvist @cyril59310 @dodog @Gringit @helakostain @jamalkamaladdin @Kodashas @mcasellas @ueskici @xavivars)

---

### 2.5.3 (2026-08-22)

### 🐞 Bug Fixes
- #7754 fix: release with wrong version number

---

### 2.5.0-build.1 (2026-08-18)

底包更新至 9.4.0，无功能变更

---

### 2.5.0 (2026-08-01)

#### 2.5.0

### Uncategorized

### 🆕 New Features
- #7645 Add `next-rootless` docker tag 
- #7607 feat: allow unlimited interval rather than 24 days 
- #7597 feat: add voice call option to Plivo notification provider (Thanks @sarveshpatil-plivo)
- #7584 feat: add Plivo SMS notification provider (Thanks @sarveshpatil-plivo)
- #7571 feat: add Ooredoo (Maldives) SMS notification provider (Thanks @islandboymv)
- #7569 feat: Add WxPusher SPT (WxPusher simple push token) notification provider (Thanks @zjiecode)
- #7546 feat: add Flowtriq DDoS detection notification provider (Thanks @jacob-masse @FlyingDove2493)
- #7525 feat: add tracking support on status pages for rybbit analytics (Thanks @DanielOberlechner)
- #7506 feat(notification): add additional headers option for SMTP (Thanks @dnagy)
- #7214 feat: add NTP monitor type for network time protocol monitoring (Thanks @henricook)
- #7114 feat(system-service): add PM2 picker and platform selection (Thanks @KraoESPfan1n)

### 💇‍♀️ Improvements

### 🐞 Bug Fixes
- #7654 fix: correct 12 spelling errors across codebase (Thanks @jannikbx)
- #7641 fix: RSS service status description is wrong 
- #7618 fix: widen stat_daily up/down columns from SMALLINT to unsigned INTEGER (Thanks @kushiemoon-dev)
- #7599 fix: reduce rate-limit log spam when quota is healthy (Thanks @hexonal)
- #7590 fix: double // in badgeUrl breaking Badge generator functionality (Thanks @jaimeagudo)
- #7588 fix(domain-expiry): clarify unsupported RDAP warning (Thanks @arturict)
- #7542 fix: resolve Steam monitor hostnames (Thanks @yuminn-k)
- #7520 fix(discord): timezone with `dayjs.utc()` (Thanks @skkzsh)
- #7516 fix: omit resolver port from DNS monitor service URL (Thanks @skkzsh)
- #7515 fix(monitor): screenshot_delay not saved when editing browser engine monitor (Thanks @GhadiSaab)
- #7472 fix: add timeout functionality to kafka (Thanks @jfgsilva)
- #7465 fix: preserve saved protocol when loading Globalping ping monitor (Thanks @titojuanc)
- #7460 fix: prevent tags dropdown from overflowing viewport (Thanks @Subrat-Dwivedi-22)
- #7290 fix: allow mqtts:// in MQTT monitor (Thanks @Mrstragr @chennin)

### ⬆️ Security Fixes
- #7538 #7349 chore: Update dependencies 
- #7508 chore: Set 14 days cooldown for npm update to mininize the supply-chain-attack 

### 🦎 Translation Contributions
- #7521 #7477 chore: Translations Update from Weblate (Thanks @aindriu80 @Aluisio @andibing @AnnAngela @AntonPalmqvist @arcanjobr @bill162 @ctih1 @cyril59310 @dodog @firedur @Goudarz @Gringit @helakostain @ivanbratovic @kamine81 @kiznick @Mr-Mmmc @MrEddX @OnyxOracle @PolarniMeda @ramazansancar @samsilveira @superpep)

### Others
- #7544 chore: change analytics_type to string type from enum 
- #7543 chore: add build "pr-test" workflow, add a message for testing to new pr. 
- #7541 chore: Add an ability to enable node.js inspector 
- #7535 chore: Remove meaningless entries from en.json 
- #7496 chore: Login form minor changes

---

### 2.4.0-build.25 (2026-07-25)

CI 工作流变更
无提交信息

---

### 2.4.0-build.24 (2026-07-25)

CI 工作流变更
无提交信息

---

### 2.4.0-build.23 (2026-07-25)

CI 工作流变更
无提交信息

---

### 2.4.0-build.22 (2026-07-25)

Dockerfile 变更
无提交信息

---

### 2.4.0-build.21 (2026-07-24)

CI 工作流变更
无提交信息

---

### 2.4.0-build.20 (2026-07-24)

CI 工作流变更
fix(baihu): add BH_SERVER_URL_PREFIX for Ingress support; fix(ci): config/version.yaml changes no longer trigger rebuild

---

### 2.4.0-build.19 (2026-07-24)

CI 工作流变更
fix(ci): show per-architecture compressed size using regctl in build summary

---

### 2.4.0-build.18 (2026-07-24)

CI 工作流变更
fix(ci): summary uses always() + remove imagetools; all healthchecks add -o /dev/null

---

### 2.4.0-build.17 (2026-07-24)

Dockerfile 变更
build(uptime-kuma): Dockerfile 变更 → 2.4.0-build.16

---

### 2.4.0-build.16 (2026-07-24)

Dockerfile 变更
fix(uptime-kuma): npm rebuild native modules in runtime stage to prevent ABI mismatch

---

### 2.4.0-build.15 (2026-07-24)

Dockerfile 变更
feat: ja3 curl-impersonate + pycurl-ja3 + sign labels

---

### 2.4.0-build.14 (2026-07-24)

CI 工作流变更
fix(ci): 过滤 bot 提交避免 CI 自触发 config.yaml 循环重建

---

### 2.4.0-build.13 (2026-07-24)

CI 工作流变更
fix(ci): file_sha 在 commit 后更新，避免 CI 自触发的 config.yaml 循环重建

---

### 2.4.0-build.12 (2026-07-23)

config.yaml/version.yaml 变更
build(qdtoday): Dockerfile 变更 → 20250803-build.14

---

### 2.4.0-build.11 (2026-07-23)

CI 工作流变更
fix(s6): stage2_hook 后台轮询等待 legacy-services 就绪

---

### 2.4.0-build.10 (2026-07-23)

Dockerfile 变更
Merge branch 'main' of https://github.com/solarflows/HomeAssistant-Addons into feat/upgrade-base-image

---

### 2.4.0-build.9 (2026-07-23)

config.yaml/version.yaml 变更
build(filebrowser-quantum): CI 工作流变更 → 1.5.0-stable-build.8

---

### 2.4.0-build.8 (2026-07-23)

CI 工作流变更
fix(s6): cont-init 末尾 rm down 文件，修复 legacy-services 不自动启动

---

### 2.4.0-build.7 (2026-07-23)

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

### 2026-07-23 - 手动触发强制重建

---

### 2.4.0 (2026-07-22)

### 🆕 New Features
- #7434 feat(notification): add EgoSMS SMS provider for Uganda (Thanks @kristianinc @cursoragent)
- #7420 feat: Add incidents to RSS (Thanks @dj-tuxis)
- #7365 feat: Add VKTeams bot notification provider (Thanks @aleshasam)

### 💇‍♀️ Improvements
- #7433 feat: add optional token field for gamedig monitors (Thanks @aminoacidity)
- #7415 feat: Adding bearer token  (Thanks @aminoacidity @nyeswant)
- #7431 fix: Add bearer token support to WebSocket upgrade monitor (Thanks @aminoacidity @nyeswant)
- #7373 fix: update link to documentation about API keys (Thanks @eleanordoesntcode)

### 🐞 Bug Fixes
- ~#7453 fix(docker-only): add Let's Encrypt Gen Y root certificates~ (Please ignore this change)
- #7451 fix: handling npm 11.16.0 
- #7351 fix: NTLM monitor over plain HTTP fails with 400 Bad Request (Thanks @karzac)

### ⬆️ Security Fixes
-  (Admin only/Authenticated only) Fix: LiquidJS is Vulnerable to Remote Code Execution, a vulnerability from an upstream dependency. In Uptime Kuma, LiquidJS should be used in notification template. (https://github.com/advisories/GHSA-gf2q-c269-pqgc)

### 🦎 Translation Contributions
- #7366 #7353 chore: Translations Update from Weblate (Thanks @aindriu80 @Aluisio @andibing @AnnAngela @Arden-Ahmad @bartoostveen @cyril59310 @dodog @Gringit @helakostain @ivanbratovic @Jumala9163 @Kf637 @master3395 @MrEddX @OnyxOracle @PolarniMeda @samsilveira @toniv90 @ttymayor @Virenbar @xuantan97)

### Others
- #7432 chore: Implement dev data directory handling for non-master branches 
- #7390 fix: normalize hidden log level lookup (Thanks @aqilaziz)
