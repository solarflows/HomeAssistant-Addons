### 2.9.8.1 (2027-01-02)

底包更新至 22.1.1，无功能变更

---

### 2.9.8 (2027-01-02)

- **`v2.7.9` 经典画像一键开关（`upstream.client_platform = "legacy_279"`，覆盖 CN 桌面端 + CN CLI，Python + Go + UI）**：保留新版全部功能同时将 CN 桌面端还原为 `5.11.3 / CLI 2.176.0`、将 CN `product=cli` 还原为 `CLI/2.168.2 / SDK 6.25.0`，统一走 `copilot.tencent.com`、省略 `extra_vars` / `X-Device-Token` / `X-Device-Token-Error`（桌面端同时省略 `cache_retention` 与 gzip，CLI 保留 `cache_retention: "long"` 与 gzip）；并修复 Linux `5.11.8` 模式下 `harnessVersion` 仍写成 `2.185.0` 的不一致（统一为 `2.176.0`）。
- **CN 设备令牌严格门禁（`upstream.device_token_strict`，解决 #306，默认关闭）**：开启后若普通 CN 账号缺少 `X-Device-Token` 或推送令牌过期超过 300s，在出站前返回 HTTP `503` 且不冷却账号；自动豁免 `legacy_279`、`linux`、`intl`、企业号与静态 API Key。
- **`/v1/models` 补充免费/倍率元数据 + 可选名称标倍率（解决 #310，Python + Go + UI）**：常驻返回 `is_free` / `isFree`、`price_factor` / `priceFactor`，并新增默认关闭的 `model_name_price_tag` 开关（开启后在 `name` 末尾追加 `(免费)` / `(×0.21)`）。
- **账号校验能力 5 件套（整合 PR #304，Python + Go 续期对齐 + 面板）**：新增 `refreshExpiresAt` 跟踪与本地过期预检、`/v2/plugin/account(s)` 上游账号信息校验与 `POST /accounts/validate`、设备码登录 `/v2/plugin/device/auth/code`、Web 会话 Cookie（`wb_web_session.py`，0600 存储、排除备份），以及 `workbuddy-desktop.*.info` 备份导入；新增 `tests/_test_account_validation_extra.py` 与 Go `account_validation_test.go`。
- **慢速模式新增可选子模式「一账号一会话」（`slow_mode.spread_sessions`，整合 PR #309，默认关闭）**：默认保持原有「单账号锁定排队等待」不变；开启后首选账号满载时将新会话分流至下一个空闲健康账号并保留会话亲和性，仅全部可用账号占满时才排队等待/报繁忙。
- **测试**：全套 **435 个套件（324 Python + 111 JS）** 与 Go 4/4 包全量测试全部通过。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.9.8.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.9.8.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.9.8-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.9.8-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.9.7.2 (2027-01-02)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.9.7-build.1 (2027-01-01)

底包更新至 22.1.0，无功能变更

---

### 2.9.7 (2026-12-31)

- **API Key 三档号池隔离（`pool_scope`: `""` / `"media"` / `"all"`，Python + Go + 面板 UI）**：默认 `""` 仅返回聊天模型；`"media"` 仅返回对应渠道媒体模型、生图/生视频强制路由至媒体池账号并拒绝聊天路由（403）；`"all"` 合并返回聊天与媒体模型，方便无限画布等单 Key 场景；新增 `tests/_test_api_key_pool_scope.py`、`tests/_test_api_key_pool_scope_ui.js` 与 Go `key_pool_scope_test.go`。
- **推理直连分流（`upstream.inference_direct`，Python + Go + 面板 UI）**：新增 `upstream.inference_direct` 开关（默认关闭），开启后聊天/媒体推理请求直连上游降延迟，登录/刷新/签到/积分等账号任务仍走账号绑定代理槽；新增 `gateway/cmd/wb-gateway/inference_direct_test.go`。
- **Linux `5.11.8` 模式登录与目录请求头全链路对齐**：修复开启 `cn_linux` 时 `poll_login` 与 `/v3/config` 目录拉取仍混用 Windows `5.13.2` UA 或重发 `X-Device-Token` 的问题，确保登录、换令牌、目录刷新与对话全程身份一致。
- **后台 `/v3/config` 目录刷新 401/12153 隔离与候选轮换**：新增 `AccountPool.representative_candidates` 最多顺延尝试 5 个候选账号，对确认吊销（`12153` / `revoked`）标 `token_expired` 落盘隔离，对瞬时 401 使用 300 秒目录级跳过缓存避免空刷死号且不影响健康聊天调度；新增 `tests/_test_linux_login_catalog_and_inference_direct.py`。
- **上下文窗口与最大输出可配置 + camelCase 字段（整合 PR #302，修复 #299）**：Python + Go `/v1/models` 补齐 `maxInputTokens` / `maxOutputTokens` 与 `context_length_default` / `max_output_tokens_default`；新增 `context_window_cap`、`context_window_overrides`、`max_output_overrides` 设置与模型清单下拉切换，并修正模型来源横幅压缩问题。
- **Go 内核放行 Hermes 消息级 `token_count` 提示字段（修复 #298）**：在 `deep_protocol.go` 的 `protocolChatMessageHints` 中按数值校验放行且不转发上游，解决 Hermes 工具调用后下一轮 400 中断问题。
- **网页工具 follow-up 路由透传 & 路由统计 GET 入口（整合 PR #300 + #295）**：`follow_up_with_tool_results()` 补齐 `allowed_models` / `routing_order` 参数防按 Key 路由触发 502；补齐 `GET /settings/routing/stats` 路由修复 24 小时统计 404。
- **慢速模式排队超时与动态代理换 IP 健康状态同步（整合 PR #296 + #297）**：Python 慢速模式排队改用 `CHAT_SLOT_WAIT_SECONDS`（默认 30s）并在锁定号失效时立即重选，CodeArts / 小浣熊复用锁定号校验 `has_model()`；API 动态代理换 IP / 改提取链接清除旧出口 `health_*` 并增加 CAS 防陈旧结果回写。
- **测试**：全套 **434 个套件（323 Python + 111 JS）** 与 Go 4/4 包全量测试全部通过。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.9.7.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.9.7.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.9.7-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.9.7-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.9.6-build.1 (2026-12-30)

底包更新至 22.0.1，无功能变更

---

### 2.9.6 (2026-12-30)

- **慢速模式 + 临期账号优先（Python + Go + 面板 UI）**：新增 `slow_mode` 设置，支持按渠道（`cn` / `intl` / `codearts` / `raccoon`）锁定单健康账号、单连接、支持自定义单账号并发上限（`1–100`，默认 `1`），繁忙时排队等待不拉起第二个号（且不阻塞其他渠道）；仅在当前账号触发限流/冷却/额度耗尽/401/不可用时才顺延切换；可选 `prefer_expiring` 在首次选号/切号时优先挑积分最早到期的账号；新增 `tests/_test_slow_mode.py`、`tests/_test_slow_mode_ui.js` 与 Go `slow_mode_test.go`。
- **代理槽定时健康探活与故障自动转移（#288）**：新增 `backend/wb_proxy_health.py`（已登记 `release/portable.txt`）与 `proxy_health` 设置，支持定时探活、连续失败达阈值标记为「异常」、按策略（`none` / `other_slot` / `other_slot_or_direct` / `direct`）自动转移并在恢复后自动切回原槽；新增 `POST /proxy/slots/health-check` 与面板探活条；新增 `tests/_test_proxy_health_failover.py`。
- **OAuth 登录防 12153 与并发加固（整合 PR #289 + #290）**：未开启 `session_heartbeat` 时 `auth/state` 不再发送桌面设备在线头（`X-Device-Id` / `X-Channel-Device-Id` / `X-Device-Name`）；`poll_login` 换 token 显式 `retries=1`、入池后立即 `pop(state)`；目录模式缺 `default.txt` 时登录兜底借用 30 分钟内新鲜 `<uid>.txt`；前端 `pollLogin` 增加 60s 窗口去重与代际标记防竞态。
- **路由调度中心（整合 PR #291）**：新增 `backend/wb_routing_order.py` 与 Go `realmFirst` 支持，支持全局与按 Key 自定义 `model_fallback` / `realm_fallback` 优先级顺序、只读试算 `POST /settings/routing/preview`、24h 统计与一级「路由调度」页面。
- **设置页主题/布局一致与动态计数（整合 PR #292）**：统一传统与 `next` 布局 `data-cat` / `data-settings-group`，移除写死计数改为动态统计，补充 `CONTRIBUTING.md` 约束与 `tests/_test_settings_theme_parity.js`。
- **测试**：全套 **431 个套件（321 Python + 110 JS）** 与 Go 4/4 包全量测试全部通过。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.9.6.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.9.6.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.9.6-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.9.6-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.9.4 (2026-12-29)

#### v2.9.4 更新摘要

- **账号表表头多选筛选（WPS / Excel 风格）**：WorkBuddy（`档位 / 标签 / 调用 / 状态 / 任务 / 活动 / 出口`）、CodeArts（`状态 / 出口 / 签到`）与小浣熊（`标签 / 状态 / 活动 / 出口`）三张账号表支持表头漏斗多选筛选（列内 OR、跨列 AND、联动计数、保留 0 命中已选项、搜索/全选/反选/清空/仅选），点击漏斗不触发排序。
- **Go 网关按账号 UID 隔离上游 TCP/TLS 连接池**：新增 LRU `accountTransportPool`（上限 `256` 槽，单号 `MaxIdleConns=16` / `MaxIdleConnsPerHost=6`），覆盖聊天、媒体与 Provider 上游调用，传输故障仅清理故障号空闲连接。
- **修复桌面指纹旧版本与统一硬件参数硬编码**：`backend/wb_fingerprint.py` 移除硬编码 `5.8.4` 与全池统一的 `10.0.26220` / `20 核 24G`，改为同步当前出站版本并按账号 UID 确定性派生 Windows / macOS / Linux 系统与硬件规格（`wb_tasks.py` 同步接入）。
- **实验性 CN Linux `5.11.8` 出站身份（默认关闭，仅 CN 桌面端）**：新增 `upstream.client_platform`（`""` 默认 Windows / `"linux"` Linux 5.11.8，支持 `WB_CN_CLIENT_PLATFORM` 覆盖），Python 与 Go 双内核对齐 5.11.8 / CLI `2.176.0` / SDK `6.25.0` / 进程级 UUIDv7 `acp-connection-id` / 4 成员 `baggage`，对话与媒体请求改发 64 字符官方报错原文 `X-Device-Token-Error` 且不发 `X-Device-Token`（刷新同时省略两头），国际版 / CLI / VSCode 不受影响；设置页「出站身份版本号」卡片内新增紧凑切换按钮。
- **流式 `tool_calls` 省略空 `function.name`（整合 PR #276 + Go 对齐）**：Python `wb_classic_content.py::_clean_chunk_obj` 与 Go `native_chat.go::cleanChatDelta` 仅删除 `delta.tool_calls[].function.name == ""` 的空占位字段，保留有效工具名、索引、ID 与参数分片。
- **防止旋转 `refresh_token` 响应丢失后重放并合并并发续期（整合 PR #277）**：Python 刷新区分「确认尚未发送（`RefreshNotSent`）」与「发出后响应丢失 / 5xx / 重定向 / 残缺回包（`_RefreshUncertain`）」，强制刷新连接 `Connection: close` 且不跟随 3xx，未知结果按 `uncertainRefreshDigest` 落盘跨重启保护并保留未过期 `accessToken`；`Account.refresh()` 与各刷新入口统一 `RLock` + `prepare_refresh()` 单飞合并；附 `docs/REFRESH-ENGINE-PARITY.md` 与双内核契约测试。

**验证**：全套 **417 个套件（311 Python + 106 JS）** 与 Go 4/4 包全量测试全部通过。

- **账号表表头多选筛选（WPS / Excel 风格）**：为 WorkBuddy（`档位 / 标签 / 调用 / 状态 / 任务 / 活动 / 出口`）、CodeArts（`状态 / 出口 / 签到`）与小浣熊（`标签 / 状态 / 活动 / 出口`）三张账号表添加表头漏斗多选筛选（列内 OR、跨列 AND、联动计数、保留 0 命中已选项、搜索/全选/反选/清空/仅选），点击漏斗不触发排序且保持 `th.textContent` 清洁；新增 `tests/_test_account_col_filter.js`。
- **Go 网关按账号 UID 隔离上游 TCP/TLS 连接池**：新增线程安全 LRU `accountTransportPool`（上限 `256` 槽，单号 `MaxIdleConns=16` / `MaxIdleConnsPerHost=6`），覆盖聊天、媒体与 Provider 请求，避免多账号在直连或同代理槽下复用同一条 TLS keep-alive 连接，传输故障仅清理故障账号空闲连接；新增 `gateway/cmd/wb-gateway/account_transport_pool_test.go`。
- **修复桌面指纹旧版本与统一硬件参数硬编码**：`backend/wb_fingerprint.py` 移除硬编码 `5.8.4` 与全池统一的 `10.0.26220` / `20 核 24G`，新增 `derive_hardware_profile(uid, os_name)` 按账号 UID 确定性派生 Windows / macOS / Linux 系统与硬件规格并默认同步当前出站版本（`wb_tasks.py` 同步接入）；新增 `tests/_test_fingerprint_and_linux_platform.py`。
- **实验性 CN Linux `5.11.8` 出站身份（默认关闭，仅 CN 桌面端）**：新增 `upstream.client_platform`（`""` 默认 Windows / `"linux"` Linux 5.11.8，支持环境变量 `WB_CN_CLIENT_PLATFORM` 覆盖），Python 与 Go 双内核同步对齐 5.11.8 / CLI `2.176.0` / SDK `6.25.0` / 进程级 UUIDv7 `acp-connection-id` / 4 成员 `baggage`，对话与媒体请求改发 64 字符官方报错原文 `X-Device-Token-Error` 且不发 `X-Device-Token`（刷新同时省略两头），国际版 / CLI / VSCode 不受影响；设置页「出站身份版本号」卡片内新增紧凑切换按钮。
- **流式 `tool_calls` 省略空 `function.name`（整合 PR #276 + Go 对齐）**：Python `wb_classic_content.py::_clean_chunk_obj` 与 Go `native_chat.go::cleanChatDelta` 仅删除 `delta.tool_calls[].function.name == ""` 的空占位字段，保留有效工具名、索引、ID 与参数分片，避免客户端覆盖已收到的工具名；同步补齐 Go `TestCleanChatDeltaOmitsOnlyEmptyFunctionNames` 与 Python 用例。
- **防止旋转 `refresh_token` 响应丢失后重放并合并并发续期（整合 PR #277）**：Python 刷新区分「确认尚未发送（`RefreshNotSent`）」与「发出后响应丢失 / 5xx / 重定向 / 残缺回包（`_RefreshUncertain`）」，强制刷新连接 `Connection: close` 且不跟随 3xx，未知结果按 `uncertainRefreshDigest` 落盘跨重启保护并保留未过期 `accessToken`；`Account.refresh()` 与各刷新入口统一 `RLock` + `prepare_refresh()` 单飞合并；新增 `tests/_test_refresh_coordination.py`、Go `refresh_contract_test.go` 与 `docs/REFRESH-ENGINE-PARITY.md`（已登记进 `release/portable.txt`）。
- **测试**：全套 **417 个套件（311 Python + 106 JS）** 与 Go 4/4 包全量测试全部通过。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.9.4.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.9.4.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.9.4-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.9.4-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.9.3 (2026-12-28)

- **Windows 本机可选官方 `turing-sdk` 自动供给器（默认关闭，洁净室实现）**：新增 `backend/wb_device_token_feeder.py`（已注册进 `release/portable.txt`）与设置组 `device_token_feeder`（默认关闭，`interval_seconds=240`、`ttl_seconds=900`），支持自动探测 `%LOCALAPPDATA%\Programs\WorkBuddy` 最高版本 `domestic` SDK 并通过同目录 `WorkBuddy-app.exe` 以 `ELECTRON_RUN_AS_NODE=1` + `CREATE_NO_WINDOW` 静默签发，写入共享 `0600` `.wb-device-tokens.state` 供 Python / Go 双内核 5 秒热读，临时文件 `finally` 清理且错误脱敏；面板新增 `POST /settings/device-token/feeder/detect` 与 `/refresh` 一键探测/立即刷新，并补充 `docs/DEVICE-TOKEN.md` 方案 0 说明。
- **修复 Go 网关未列明聊天模型报 `admission denied`（修复 #272）**：仅为 WorkBuddy `cn`/`intl` 聊天账号开启未列明聊天模型兜底（如 `hy4flash-free` 等未出现在缓存 `/v1/models` 中的模型），保持 `/v1/models` 清洁无通配符、严格保留账号禁用/冷却/白名单与 API Key 权限，并将笼统的 `admission denied` 替换为具体可读拒绝原因；同步托管快照 `wb_gateway_policy.py`（`allow_unlisted_chat=True`）。
- **Go 网关与 Python 经典内核全面口径对齐与缺陷修复（两轮深度审计）**：
  - **协议与流式**：修复 Go gzip 压缩体 `11-128` 救援与 JSON 数字码 `11128`，对齐桌面端 `harnessVersion: "2.185.0"`；补齐 Go/Python 双向 `prompt_redact`（Anthropic `tool_use.input`、Responses `custom_tool_call.input` 与 Python SSE 跨帧还原）；Python 补齐异常 `finish_reason` 归类及计费头空 `cch=` / loose 正文粘连剥离；Go & Python `/v1/messages` 流式工具调用 `stop_reason: "tool_use"` 修正（Go 同步补齐旧版 `delta.function_call` 与 DSML 恢复）；Gemini `/v1beta/models/...` 支持 chunked 传输并保留 `400`/`401`/`403`/`404`/`413`/`429` 状态码。
  - **风控、降级与鉴权**：修复 Go `model_fallback`（`6004` 降级链）运行时切换（引入 `fallbackActive` 防止 `load()` 覆写回原模型）与 API Key 模型白名单校验；Go 补齐反代 `ip_blacklist`（仅信 loopback 与 `WB_TRUSTED_PROXIES`）、`403/11140` 默认禁用 + 15 分钟域级波次熔断、`429/14018` 冷却至次日 04:00 CST；`X-Device-Token` 刷新头 `128 KiB` / Python 推送状态 `32 MiB` / VSCode 头互斥；`deepSecret` 补齐 `Api-Key`、`X-Auth-Token`、裸 `Authorization` 与外层引号剥离。
  - **多 Provider、余额、目录与账本**：修复 CodeArts `max_tokens` `65536` 兜底（无目录元数据也生效）与默认 `max_concurrent=1`、按模型超时与 `ModelEfforts`；修复 CodeArts / Raccoon 对 `/v1/messages`（空/`is_error` `tool_result`、`document`、`server_tool_use`、`output_config.effort`、`thinking.budget_tokens`）与无 `tools` `/v1/responses` 的兼容及 `protocolResponses` 空指针防护；Raccoon 识别 `200108`/`200109`/中文风控冷却并补齐 Python `hourly_limit: 0` 默认值；`/v1/balance-summary` 与 MCP `get_credit_balance` 补齐未开 `credit_guard` 快照、实时扣除账本 `AccountSpend` 与 `realm=all` 全出口汇总；`/v1/models` 对齐 `models_only_available` / `filter_models_by_key` / `exposed_models` / `realm: "all"` 且不广告禁用别名；`/v1/messages/count_tokens` 改为本地估算；`expiring_today_first` 统一 UTC+8；TTS 校验 `stream_format`、常驻模式支持 CORS `OPTIONS` 预检、生图透传 `quality` 与生视频遵循显式 `watermark`；账本对齐时区 `iso`、`cost_policy` 标记、大小写无关 `model_daily_token_limit` 及环境变量 `WB_WATERMARK_ENABLED` / `WB_DESKTOP_CHAT_COMPAT`。
- **测试**：全套 414 个套件（309 Python + 105 JS）与 Go 4/4 包全量测试全部通过。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.9.3.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.9.3.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.9.3-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.9.3-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.9.2 (2026-12-27)

- **桌面端会话上报、定时心跳、吊销状态探测与构建元数据版本号兼容**：
  - **对齐官方桌面端 `5.13.x` 会话在线协议**（默认关闭，洁净室实现）：新增 `POST /v2/plugin/auth/sessions/report`（附带每号独立 `X-Device-Id` / `X-Channel-Device-Id` / `X-Device-Name`，按指纹一次性上报）与 `/v2/plugin/auth/sessions/heartbeat`（遵守服务端 `next_heartbeat_seconds` 范围 `10..3600s`、遇 `404/501` 退避 `1800s`、遇 `401` 或 `12153` 自动停机直至重新登录）；OAuth `/auth/state` 同步携带每号 `deviceId` 头并落盘。
  - **面板配置与生命周期探测**：设置页「网络与伪装」新增「桌面端会话上报与心跳」卡片（`session_heartbeat`，默认关闭，支持开关/最小间隔/仅国内版）；账号编辑弹窗新增「会话生命周期与状态探测」区域，并新增 `POST /accounts/session-probe` 支持单号/批量主动探测。
  - **本机版本号兼容构建元数据后缀**：`wb_updates.is_newer()` 剥离合法的 SemVer 2.0 `+build.meta` 后缀后再做版本比较（远端 tag 仍严格只认 `vX.Y.Z`）。
- **模型清单页移动端精简顶部（PR #268）**：`frontend/dashboard.html` 在手机壳断点（≤860px）隐藏重复的「模型清单」标题、版本后缀、说明文字与数据来源横幅，只保留已选计数、搜索框与操作按钮；测试 `tests/_test_model_catalog_mobile.js`（24 → 28 项）。
- **CLI 身份默认支持 `X-Device-Token` 与三产品供给脚本（整合 PR #270）**：移除 Python/Go 中 CLI 身份跳过 `X-Device-Token` 的旧限制（CN 默认生效、Intl 仍由 `upstream.device_token_intl` 控制，无令牌时省略请求头且不伪造错误头）；`scripts/device-token/generate.cjs` 新增 `--client workbuddy|cli|vscode` 支持（含 VSCode `@tencent/turing-shield-sdk@1.6.3` 的 `initialize`/`fetchRiskDetect`），保留变体防呆校验与可选 `--tmf-url`；新增 `tests/_test_device_token_generator.js` 与 Go `disk_cli_device_token_test.go`。
- **放宽 `X-Device-Token` 长度与推送体上限**：兼容 Windows 官方 WorkBuddy `5.13.2` 实测 **28–38 KB** 的完整 `v3:` 令牌及后续扩容需求，Python（`wb_accounts.py`）、Go（`disk_device_token.go`）与 `scripts/device-token/generate.cjs` 的令牌上限统一从 `4 KiB` 放宽至 **`128 KiB`（131072 字节）**，HTTP 推送请求体上限从 `16 KiB` 放宽至 **`256 KiB`**，Go 推送状态文件读取上限从 `4 MiB` 放宽至 **`32 MiB`**，并同步更新看板提示、文档与回归测试（注：部分上游或反向代理单头阈值仍可能为 `64 KiB`）。
- **设置页视觉与布局全面整理**：
  - 消除 Next UI 下的重复页头标题与 `decorateCompactSection` 和 `.tw-section-head` 之间的横向布局冲突；统一各卡片右上角操作区高度、按钮与开关间距。
  - 将 `CodeArts 接入`、`小浣熊接入`、`入站 IP 黑名单`、`出站提示词双向脱敏`、`模型 6004 降级链`、`风控连坐暂停保护`、`上游正文响应超时`（2×2 思考强度网格）、`用量聚合保留窗口`、`请求列表与明细保留`、`数据备份与恢复`、`版本回退` 与 `运行信息` 等卡片内的大量内联样式迁移为语义化 CSS 类。
  - 清理高密度拥挤卡片：`模型价格估算` 拆分为单行主操作 + 工具栏 + 可折叠策略说明，去除双「保存」按钮混用；`临期积分优先` 折叠权重数学细节并给开关加独立子面板；`积分保护` 三栏严格对齐并统一数字左对齐；`设备 Token 文件` / `网页工具网关` / `模型额度窗口探针` / `剩余用量优先调度` 折叠条改为满宽显示；`更新` 子设置整合为三行对称列表并收紧键值表列宽；`运行信息` 的 `退出面板登录` 增加危险色描边区分；修复 `网关内核 → 请求去向` 表头与数字对齐及 `会话粘滞键` 圆圈 `!` 提示徽标。
  - 精简文案：去除 `全局提示词` 中暴露的内部编号 `11-128`，修复 `账号代理槽` 单字孤行换行。
- **精简「账号代理槽」界面（移除易误导的订阅转换 UI）**：主界面移除依赖外部 Linux `mihomo` + `systemd` + `PyYAML` 的订阅桥输入框与按钮，仅保留开箱即用的 HTTP / HTTPS / SOCKS5 / SOCKS5H 代理槽管理与「自动发现 mihomo 端口」；后端 `wb_subbridge.py` 与 `/proxy/subbridge` 接口保留以兼容既有部署与备份。
- **六渠道官方包横向审计对齐（Python + Go + Feeder）**：
  - **统一刷新来源头**：Python（`wb_accounts.py`）与 Go（`disk_refresh_http.go`）国内版 `POST /v2/plugin/auth/token/refresh` 的 `X-Auth-Refresh-Source` 由 `"workbuddy"` 统一改为 **`"plugin"`**（与桌面 CN `5.13.2`、桌面 Intl `5.13.4`、CLI `2.192.0`、VSCode `5.1.46889733`、IDE CN/Intl `5.1.1` 全部 6 渠道一致）。
  - **计费请求设备头互斥**：Python 计费请求在发送真实 `X-Device-Token` 时自动省去派生的 `X-Machine-ID` / `X-Session-ID`，避免设备标识冲突。
  - **版本对齐**：CLI `2.191.9` → **`2.192.0`**（Python + Go `disk_accounts_identity.go` / `deep_wire.go`），VSCode 扩展 `4.12.44272834` → **`5.1.46889733`**（Python + Go）。
  - **`generate.cjs` 变体防呆与参数补齐**：自动校验 `build/Release/turing-sdk-variant.json` 与渠道号（拒绝误将 `overseas` SDK 配 `109144`/`109137` 或将 `domestic` SDK 配 `400111`/`400101`，可用 `--allow-mismatch` 覆盖）；`binding.configure(...)` 补传第 4 个布尔参数 `false` 并支持 `--tmf-url` / `WB_TURING_TMF_URL`。
  - **识别无连字符 `11128` 渠道拦截码**：`wb_classic_limits.is_channel_rejection()` 新增匹配 JSON `"code": 11128`（不误匹配 `111280`）。
  - 更新 [docs/DEVICE-TOKEN.md](https://github.com/niyouqianma/workbuddy2api-hub/blob/main/docs/DEVICE-TOKEN.md) 四套官方 SDK 变体与渠道号对照表。
- **外部设备令牌面板可视化、单账号诊断接口与国内版 401/12153 说明**：新增脱敏单账号诊断接口 `GET /settings/device-token/accounts/<uid>`（严格按五层优先级与 CLI/国际版边界返回命中来源、脱敏前缀、字节数与提示）；设置页「设备 Token 文件」卡片新增脱敏状态徽章、一键复制推送 curl 模板、一键「清空推送」及可折叠的国内版 401/12153 本地说明块；账号详情编辑弹窗新增「外部设备令牌」区域（支持逐号立即检查、复制按号推送 curl 与清除该号推送）。新增 `tests/_test_device_token_panel_ui.js`。
- **测试**：全套 414 个套件（309 Python + 105 JS）与 Go 全量测试全部通过。

### 附：不想手动折腾命令？直接交给 AI 助手代配（可选）

> 官方客户端里没有现成的静态 `device-token.txt`，需通过本仓库的 `scripts/device-token/generate.cjs` 调用你本机已合法安装的官方 `native/turing-sdk` 动态生成（本仓库不内置任何闭源 SDK）。完整本机 / Docker `--push` 模板见 [**docs/DEVICE-TOKEN.md**](https://github.com/niyouqianma/workbuddy2api-hub/blob/main/docs/DEVICE-TOKEN.md)。可直接把下面这段话发给你的 AI 编程助手：
>
> 「请按本仓库 `docs/DEVICE-TOKEN.md` 的说明，检测我本机已安装的官方 WorkBuddy（其 `native/turing-sdk` 目录），使用 `scripts/device-token/generate.cjs` 配置每 3–4 分钟自动刷新 `X-Device-Token`（本机部署写 `device_token_file`，Docker/远程部署用 `--push`），并在执行前先列出全部命令供我确认。注意不要打印或泄露我的管理密码、API Key 或令牌正文。」

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.9.2.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.9.2.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.9.2-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.9.2-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.9.1 (2026-12-27)

- **修复 `device_token_file` 的 1KB 上限导致完整 `v3:` 令牌被静默拒收（合入 PR #265，关闭 #264）**：官方 `native/turing-sdk` 生成的完整 `v3:` 设备令牌实测 **1054–1250 字节**，Python 与 Go 双内核上限统一从 `1024` 放宽到 **`4096` 字节**（读文件预留 64B 换行余量），并严格校验**单行可见 ASCII**（`0x21..0x7e`）。
- **`X-Device-Token` 五层优先级、按号目录与双内核 5s 热读（Python + Go）**：
  1. 按号 HTTP 推送（`PUT /settings/device-token/accounts/<uid>`）
  2. `upstream.device_token_file`（单文件热读；或**按号目录** `<dir>/<uid>.txt` → `<dir>/<uid>`，**缺号严格不回退全局**防串号；OAuth 登录发起读 `default.txt`）
  3. 全局 HTTP 推送（`PUT /settings/device-token`）
  4. 账号凭据 JSON 中的 `deviceToken`
  5. 全局静态 `upstream.device_token`（存在按号推送且无全局推送时，已知 `uid` 不回退本项）
  - 缓存 TTL 从 `60s` 缩短为 **`5s`**；Go `deep_engine.go` 与 `deep_media.go` 在出站前按 `5s` 缓存动态刷新 `X-Device-Token`；`POST /settings/device-token/reload` 保持仅面板会话可调。
- **双内核共享 HTTP 推送 API（免挂文件 / 跨机直推）**：新增 `GET / PUT / DELETE /settings/device-token` 及 `/settings/device-token/accounts/<uid>`（支持面板会话 `X-Panel-Token` 或 `Authorization: Bearer <api_key>`，请求体上限 16 KiB，`ttl_seconds` `0..86400`，最多 2048 个按号条目，删号自动清理）；推送状态原子写入账号目录下 `0600` 权限 `.wb-device-tokens.state`（已排除出备份导出，绝不写入 `settings.json`），状态查询仅返回脱敏摘要。
- **外部供给脚本与文档升级**：新增零依赖 [`scripts/device-token/generate.cjs`](https://github.com/niyouqianma/workbuddy2api-hub/blob/main/scripts/device-token/generate.cjs)（支持 `--out` 原子写文件与 `--push` 直推 API，Windows 可直接通过 `ELECTRON_RUN_AS_NODE=1` 运行，仅输出长度不打印正文；不内置任何官方闭源二进制），并同步更新 [**docs/DEVICE-TOKEN.md**](https://github.com/niyouqianma/workbuddy2api-hub/blob/main/docs/DEVICE-TOKEN.md) 与看板「设备 Token 文件」脱敏状态展示。
- **修复跨日测试红灯**：`tests/_test_checkin_state.py` 改用 `wb_time.strftime("%Y-%m-%d")` 替代硬编码日期。
- **测试**：全套 412 个套件（309 Python + 103 JS）与 Go 全量测试全部通过。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.9.1.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.9.1.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.9.1-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.9.1-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.9.0 (2026-12-26)

- **合入社区 PR #259、#260、#261、#263**：
  - **PR #259**：请求列表 CodeArts 行在「账号」列直接显示用户名（`user_name`），悬停显示账号名与完整 ID（含备注），按需懒加载缓存。
  - **PR #263**：模型清单移动端布局（≤700px）新增筛选操作折叠开关，精简按钮文案，窄屏模型卡片改为三行布局；新增 `tests/_test_model_catalog_mobile.js`。
  - **PR #260**：新登默认出站身份（`default_login_products`）、重登保留原 `product` 出站身份、新登预热后置调度（`login_warmup_minutes`，支持一键提前解除并跳过首登即签）。
  - **PR #261**：代理槽单槽绑定上限（`max_accounts`）、`{uid}` / `{session}` 粘滞会话模板、独占槽 `reloginUid` 老号重登、快捷新增槽位与密码掩码切换，以及国内出口探测回退。
- **`X-Device-Token` 全链路、文件优先与 60s TTL（Python + Go）**：统一 `device_token_file` > 账号 `deviceToken` > 全局 `device_token` 优先级，文件缓存 TTL 缩短为 `60s`；国内版默认开启、国际版默认关闭（新增 opt-in `upstream.device_token_intl: false`）；Python OAuth 登录链路（`POST /v2/plugin/auth/state` 与 `GET /v2/plugin/auth/token`，不发往 `LOGIN_ACCOUNT_PATH`）支持注入并持久化 `deviceToken`（支持 `CODEBUDDY_LOGIN_DEVICE_TOKEN` / `CODEBUDDY_LOGIN_DEVICE_TOKEN_FILE` 环境变量覆盖）；Go 新增 `disk_device_token.go` 并接通请求头与续期路径；新增 [docs/DEVICE-TOKEN.md](https://github.com/niyouqianma/workbuddy2api-hub/blob/main/docs/DEVICE-TOKEN.md) 说明 CN 20 次请求 `12153` 吊销原因与外部 Feeder 刷新方案。
- **Python 异常 `finish_reason` 归类**：`backend/wb_classic_chat.py` 在流式与非流式响应中识别 `error` / `abort` / `aborted` / `network_error`；非流式保持 HTTP 200 与原响应体并记为 `upstream_aborted`，流式 `error` 记为 `failed`、其余异常记为 `upstream_aborted`。
- **5.13.x 真机协议头对齐（Python + Go）**：`desktop_compat` 模式下非 API Key OAuth 请求补齐 `X-Auth-Method: bearer` 与 base64 JSON `X-Userinfo`（API Key 维持 `api_key` 且不发 `X-Userinfo`）；国际版 5.13.4 桌面端对话 UA 对齐双驼峰 `WorkBuddy/5.13.4 WorkBuddy/5.13.4 CLI/2.185.0`（保留 `X-Client-Product: workbuddy-ai`）。
- **测试**：全套 412 个套件（309 Python + 103 JS）与 Go 全量测试全部通过。

### 附：国内版 `X-Device-Token` 配置教程

> 完整图文/排障说明见 [**docs/DEVICE-TOKEN.md**](https://github.com/niyouqianma/workbuddy2api-hub/blob/main/docs/DEVICE-TOKEN.md)。本仓库与 Docker 镜像不内置官方 `turing-sdk` / `node.exe` / Wine，也不会伪造假 token。

1. **先看是否需要配**：仅使用国际版（Intl）或 CLI 身份**无需配置**（`upstream.device_token_intl` 默认为 `false`）；仅当国内版（CN）账号出现「重登后 20 次请求正常、第 21 次 `401` / `12153` 吊销」时需要配置。
2. **准备外部定时生成的 token 文件**：用外部脚本每 **3–4 分钟**调用官方 WorkBuddy 桌面端的 `native/turing-sdk` 生成真实 `v3:...` 令牌，原子写入单行纯文本文件（≤ 1KB）：
   - **Windows 宿主机**：用 Node 22 加载本机官方客户端 `native/turing-sdk/`，定时原子写入 `C:\workbuddy\device-token.txt`。
   - **Linux 无头服务器**：安装 `wine64`，准备官方 `native/turing-sdk/` 与 Windows 版 `node.exe`（v22.21.1），用 `systemd.timer`（如 `OnUnitActiveSec=180s`）定时生成并原子替换；注意把 stdout/stderr 重定向到临时文件避免 `wineserver` 占用管道卡死。
   - **Docker / NAS 部署**：建议**只读挂载目录**（如 `-v /host/path/turing-token:/app/turing-token:ro`），避免宿主机 `mv` 替换单文件后 inode 脱钩。
3. **在网关配置路径（免重启）**：
   - **网页看板（推荐）**：打开 **「设置 → 网络 → 设备 Token 文件」**，填入绝对路径（Docker 填容器内路径，如 `/app/turing-token/device-token.txt`）→ 点 **「保存路径」** → 点 **「重新加载」**，确认显示 `来源：文件` 与脱敏长度（之后每 60 秒自动重读）。
   - **或编辑 `settings.json`**：在 `upstream` 中添加 `"device_token_file": "/app/turing-token/device-token.txt"`（可选 `"device_token_intl": false`），再调用 `POST /settings/device-token/reload` 立即清缓存。
4. **重新扫码登录 CN 账号（关键）**：已有无 token 或已吊销的旧会话不会因事后补填文件而恢复。确认文件已加载后，请对 CN 账号重新执行一次 OAuth 登录——`auth/state` 与 `auth/token` 会自动携带并持久化该 `deviceToken`（不会发往 `LOGIN_ACCOUNT_PATH`）。
5. **说明**：当前 `upstream.device_token_file` 为**全局单文件**，启用后全部非 `cli` 的 CN 账号共用同一实时 token（与 `workbuddy2api-panel` 一致）；请勿随机伪造假字符串。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.9.0.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.9.0.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.9.0-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.9.0-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.8.9 (2026-12-26)

- **v2.8.8 后全面代码审计修复（14 项 P1 + 8 项 P2）**：
  - Go 内核：移除 `TM.00001041` 积分耗尽误判（仅按 `429` 换号短退避，不触发 10m 整号冷却）；`providerStream.next()` 放行 `event: error` 并解析嵌套 `error` / `msg`；修复 `streamToolCallTracker` 无 `index` 续片拆分与 key 碰撞，补齐 `providerTruncated` 透传，截断时保留 `[DONE]` 下发且不漏写 `review_required`；修复 `401` 跨出口回退与重试循环未重置 `providerErr`；关闭思考时不注入 `reasoning_summary: "auto"`，动态读取 `x-ide-version` 与大小写无关的 `x-conversation-id`。
  - Python 后端：移除 `_is_credit_exhausted_message` 中的 `tm.00001041`；`open_chat` 快速 `429` 严格按 `allowed_accounts` 过滤且 `update_auth` 不在冷却期清空 `last_error`；`credit_exhausted_streak` 在重登 / `enable` / `clear_cooldown` / 非积分错误时清零；Anthropic `/v1/messages` `429` 补齐 `reset_at` 与 `Retry-After`；音频 `<3` 号池遇到 `no_usable_account` 时保留真实上游 `last_error`；`_fetch_credits_fallback` 保留旧 `prev_checkin` 时间戳且续期后刷新外层 `headers`；`sweep_growth_tasks` 先领取已达标项且跳过 `auto` 任务接取；`StreamToolCallValidator` 合并无 `index` 续片；`_reasoning_requested` 排除禁用取值。
  - 前端面板：`todayStamp()` 对齐 `stats_tz_beijing`；任务/补签/进度条/国际版选择器排除已确认吊销账号；`openActivityHistoryFailed(realm)` 按区域过滤并过滤今日已签/异常号；`retryActivityModal` 改用 `ACTIVITY_RETRY_BUSY` 刷新计数，`runAllDailyTasks` 增加跨按钮互斥与规范空闲文案；`#logGroups` 改用分类精确筛选、`stats_tz_beijing` 时间解析与单调 `lastMark` 已读标记；`renderGrowthAccounts` / `updateGrowthOption` 跳过国际版下拉；`sweepGrowthTasks` 计入缺 `failed` 的 `ok: false`；修复 PR `#251` 手机端两条被覆盖的 CSS 规则。
- **修复 CodeArts 积分耗尽与凭证失效处理（关闭 #243、#244、#245）**：Go 内核 `parseProviderError` 补读 `error_msg`，并将 CodeArts `HTTP 400 / 402 / 429` 及内嵌 SSE `TM.00001050` / 积分耗尽文案统一映射为 `429` 并冷却账号 10 分钟（#243）；Python 内核 `refresh_token_for` 统一识别 `refresh code has expired`、`invalid refresh token` 等失效文案以正确标记 `needs_relogin`（#244）；Python 内核 `open_chat` 对 `CREDIT_EXHAUSTED` 增加按账号指数退避（600s → 1200s → 2400s → 3600s，成功即清零）、单请求最多探测 4 个耗尽账号、全池因积分耗尽冷却时直接返回带 `reset_at` 的 `429`，并由 `wb_http_core._error` 补发 `Retry-After` 响应头（#245）。
- **放宽 Go 内核换号重试上限（关闭 #246）**：`deep_engine.go` 新增 `deepRetryCap()`，对 `401` / `429` / 首包前瞬时失败按 `clamp(账号数 - 1, 2, 8)` 动态重试（`provider` 分支同步支持 `401` 换号），`5xx` 保持最多 2 次重试。
- **修复「每日积分换算」小样本尖峰拉偏纵轴（关闭 #236）**：`#modelCreditTrend` 新增默认勾选的「隐藏小样本尖峰」开关（`< 10 笔且 < 100K Token`）；存在可靠样本日时将其排除出曲线与纵轴缩放，全为小样本时按灰色绘制并防止 `max <= 0` 异常，表格仍保留全部日期并标示 `小样本` 徽标。
- **合入社区 PR #247、#249–#254（感谢 @qq928820655）**：修复 `HTTPError` 无 `fp` 时的 `http_error_detail` 崩溃（#247）、国际版积分刷新同步写入签到状态（#249）、积分明细弹窗打开滚回顶部（#250）、`≤400px` 手机端账号工具栏两排各 4 按钮对齐（#251）、签到成功后顺手刷新积分快照（#252）、签到/活跃当日闸门与积分包时间戳对齐统计时区（#253）、TTS/ASR 换号耗尽保留真实上游错误原因（#254）。
- **5.13.x 真机协议补齐（Python + Go）**：桌面端与 CLI 出站 chat body 补齐 `cache_retention: "long"`、`reasoning_summary: "auto"`（开启思考时）与 `extra_vars`（含 `initiator` / `interactionType` / JSON 字符串 `harnessMetadata` 与按会话派生的稳定 UUIDv7 `contextWindowId`，遵循「缺才补、已有不动」）；`desktop_compat` 模式补齐 `X-Auth-Method` 与 `X-Feature-Module: chat`。
- **流尾半截 `tool_call` JSON 校验（Python + Go）**：流式转发收尾时按 `index`/`id` 校验累计的 `tool_calls[].function.arguments` 是否为合法 JSON，不修改已下发字节与 HTTP 状态码，发现截断时将该请求记为 `upstream_aborted` 并输出 `WARN` 归类日志，便于排查 Agent 断尾问题。
- **运行日志「错误与警告汇总」面板升级**：支持按时间窗口（近 1 小时 / 今日 / 全部缓冲）和错误类型（`12153 / 会话吊销`、`11140 / 账号封禁`、`6004 / 额度撞线`、`工具调用被剪断`、`429 / 上游限流`、`401 / 凭证失效`、`5xx / 上游异常`）优先级聚合，提供样本预览、一键筛选与「标为已读 / 隐藏已读 / 全部标为已读」（新错误到达自动重新亮起）。
- **任务中心「补领清扫」（Python + 前端）**：新增纯领奖/接取接口 `POST /tasks/sweep`（`wb_tasks.sweep_growth_tasks`，仅 `accept` 待接取任务与 `claim` 已达标未领任务，绝不模拟行为事件，排除 `black_cat`，含单账号互斥锁），并在「一次性 / 活动福利」区块新增带串行逐号进度的「补领清扫」按钮。
- **「每日任务」三卡布局重构与国际版账号选择器**：将 `#sectionDailyTasks` 拆分为「总控 / 国际版每日签到 / 国内版每日福利」三张独立卡片，补齐国际版今日签到进度条、失败快捷跳转胶囊及对称的「全部国际账号 (批量)」下拉选择器（与国内版各自独立选择）；错峰延时与整点错峰参数明确标注为「全局错峰」（同时作用于国际版和国内版签到）。
- **账号列表「快捷签到」更名为「快捷补签」**：文案与悬停提示明确说明「自动跳过今日已签成功的账号，仅对未签/失败的账号补签；有勾选时只处理勾选的账号」。
- **「签到记录」弹窗内新增手动重签**：失败的签到记录行尾提供「重签」按钮，弹窗顶栏提供「手动重签」（选中单号时）或「重签失败项 (N)」（全部账号视图下按去重失败项串行重签），完成后自动刷新弹窗流水、今日活动状态与账号表。
- **WorkBuddy 自动化任务与快捷补签补齐串行逐号进度**：`一键国际版补签`、`一键国内版补签`、账号列表 `快捷补签`（预先排除今日已签号并保留随机延时）、`猫猫旅行`、`连登管家与抽奖`、`夜猫子任务` 与 `一键完成一次性任务` 批量执行时均改为串行逐号调用并实时更新按钮进度（`done/total`）；`一键完成一次性任务` 按号实时追加日志到日志框；`一键执行每日任务` 显示步骤进度。
- **待办**：CodeArts / 小浣熊页面的批量按钮（刷新积分 / 签到 / 测试）后续按需补齐逐号进度。
- **测试**：全套 406 个套件（307 Python + 99 JS）与 Go 全量测试全部通过。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.8.9.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.8.9.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.8.9-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.8.9-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.8.8 (2026-12-25)

- **会话已吊销自动禁用（Python + Go）**：上游确认吊销会话（如 `12153` / `externalRevocation` / `refresh token revoked`）时，Python 与 Go 端同步自动置 `enabled=false`（启动加载时也会把存量已确认吊销账号归一化为停用，防止面板绿开关误导），点「重登」重新授权成功后自动恢复启用。
- **总览区域卡片账号明细拆分**：国际版 / 国内版 / CodeArts / 小浣熊 4 张卡片底部在 `N/M` 下新增「正常 / 异常 / 停用 / 共」直观拆分（已吊销或封禁账号即便自动停用仍归入「异常」，严格满足 `正常 + 异常 + 停用 = 共`；悬停可查看完整明细）。
- **修复 Go 限流冷却未同步到面板及限流日志缺 `realm`（关闭 #241）**：Go `deep_engine.go` 写入 `plan.Realm`，Python `UsageObserver` 增量同步 Go 模型级 / 账号级冷却与撞线事件至面板「状态」与「恢复时间」列，且不覆盖更新的 Python 冷却记录。
- **对齐最新官方客户端与协议指纹（Python + Go）**：CLI 对齐 `2.191.9` / SDK `7.39.0`，桌面端对齐国际版 `5.13.4` / 国内版 `5.13.2`，macOS `X-Client-Platform` 统一为 `macos`；Go 端补齐 `x-stainless-os/arch/runtime-version` 与 `trace/b3` 报头，`desktop_chat_compat` 补齐 `X-Agent-Core` / `cache_retention: "long"` / `gzip`；`/v2/plugin/auth/token/refresh` 补齐 `X-Client-*` / `trace/b3` 与 `X-Device-Token` 透传。
- **生产稳定性与安全修复（P2 批量热修）**：修复 Go native 路径失败记账（`403/11140` 禁号、`429/6004` 模型冷却、`429/14017` 试用激活）、价格刷新缓存绕锁与目录 `.tmp` 竞态、临期优先调度并发安全与 `SessionAffinity` 内存上限、`wb_classic_probe.py` 429 冷却改按 `upstream_model` 并补 `Retry-After` 兜底、媒体视频防重复扣费与 Go `X-Realm`、单号签到绕过封禁号与任务进度原子落盘，以及前端模型表排序/列合并/切出口竞态等 5 项退化修复；导入导出移除代理字段并新增「导入后默认停用」选项；更新官方交流群链接为 `https://t.me/wb2api_hub`。
- **合入社区 PR #227–#235、#237（感谢 @YFloret、@daviesjoin-afk）**：默认保留免费/基础模型、CodeArts 一次性 `refresh_token` 竞态防护、Go 会话亲和成功后绑定、全局设置 Go 策略校验与 fail-open、node 指纹刷新改走本地 uTLS 桥并增加 401 后台自救、托管模式去水印鉴权与外部入池接口、API Key 单行增量保存、托管文件锁有限重试与原子回滚、总览卡片与账号列表可用口径统一排除失效凭证、托管模式主动保活滚动续期（默认关闭，按需在面板开启）。
- **测试**：全套 402 个套件（305 Python + 97 JS）与 Go 全量测试全部通过。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.8.8.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.8.8.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.8.8-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.8.8-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.8.7 (2026-12-24)

- **修复 CodeArts 定时保活误报成功（关闭 #222）**：`keepalive()` 在提前续期遇到临时网络错误、HTTP 5xx 或拒签时返回 `ok=false` 并给出 `failed/auth_rejected/uncertain` 摘要，不再把 `refreshed=0` 计为成功；普通对话保留临时错误回退，新增 `tests/_test_codearts_keepalive.py`。
- **修复 Go 网关 5 项调度/协议问题**：公平队列跳过小时限额已满的等待者、免费模型免除日积分上限（仍保留日 token/单模型上限）、准入遇到 HTTP 429 也继续换号/出口回退、统一身份别名不再被目录过滤漏掉、chat/Responses/Anthropic 工具调用配对裁剪修复。
- **修复 Python 核心与账号安全 4 项**：账号保存加锁并防止已删除/重登旧对象回写或复活、临时积分刷新失败不再把账号误标 `token_expired`/需重登、备份导入 400 不再重复 drain 卡死、`WB_POOL_SCOPE=media` 下管理接口不再被 text 池 503 拦截。
- **修复定价与目录缓存**：`pricing-markup.json` 变更会立即刷新定价输入签名、折叠指纹、ETag 与行级成本记忆；`read_cached_remote_catalog()` 改为纯读取，不再污染 `wb_tiers`、`_catalog_raw`、`_intl_live_model_ids`。
- **修复 CodeArts / Raccoon / 管理接口**：重新登录清除 `needs_relogin`/认证计数（保留手动停用）、preflight 错误与并发重试只释放一次池槽、acquire 竞态不再排除健康账号、Raccoon 保活如实报告失败、HTTP 403/429 的 200108/200109 风控码触发整号冷却、`/catalog/test-models` 正确解包 3 元组。
- **修复 WebGateway / 网页工具**：校验后固定连接 IP 防 DNS rebinding、gzip 解压按上限流式截断、恢复 SOCKS5/SOCKS5H 代理、Anthropic multi 模式接管与 `queries` 列表/域名限制透传、WorkBuddy fetch `start_index` 分页修正、中央域名/时间范围过滤。
- **修复媒体与管理**：视频下载文件名含任务 ID 并原子落盘防覆盖、输入图 SSRF 使用 `is_global` 且固定已验证 IP/走 Go 出站、提交队列 `submitting` 纳入并发与账号占用、仅明确拒签参数标 `rejected`（瞬时无号/限流重排队，模糊错误不再宣称未扣费）、批量接口校验 `uids` 空列表/非数组。
- **前端安全修复**：行菜单 `esc` 兜底导出、分析维度表/环形图/展开行 HTML 转义、分组标题内联 `onclick` 移除用户数据拼接改 `data-group` 委托。
- **合入社区 PR #224 / #225 / #226（感谢 @daviesjoin-afk、@YFloret）**：`#224` 按实时 `benefit` 将 CodeArts `glm-5.3-flash` 写入 Go 目录并补齐推理元数据；`#225` 将 `glm-5.3-flash` 纯文本覆盖限定 WorkBuddy 渠道、CodeArts 保留视觉；`#226` 刷新模型清单选择代表账号时跳过已停用/凭证吊销账号。
- **界面与体验**：保存 v2.8.6 后导航、总览、账号表、积分与用量等界面细化，并补齐 PR #223 目录勾选守卫及 `glm-5.3-flash` 视觉说明；账号表「状态」列将模型级冷却/撞线统一显示为 `模型冷却`（多模型为 `模型冷却 N`，悬停保留撞线与恢复明细），账号级冷却去掉冗余秒数改为 `冷却中`（时间由「恢复时间」列展示）。
- **修复账号测试 429/6004 误按 60s 整号冷却**：`wb_classic_probe.py` 现正确解析 `429` 重置时间与 `6004` 配额撞线，按模型粒度冷却至 `reset_at` 并持久化免费模型 cap / 挂窗口探针，不再连坐其他模型。
- **修复 CI 检出脏路径**：`tests/_test_codearts_keepalive.py` 改用 `tempfile.TemporaryDirectory()`，避免 Linux 上生成字面量 `C:\fake-accounts/` 目录导致 `check_clean_checkout.py` 失败。
- **测试**：全套 400 个套件（304 Python + 96 JS）与 Go 测试全部通过。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.8.7.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.8.7.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.8.7-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.8.7-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.8.6 (2026-12-23)

- **修复「网关模型清单」空数组 `selected_models: []` 阻塞 `/v1/models` 返回**：未勾选任何模型时视为不限制、默认全放行，仅在勾选了部分模型时启用白名单过滤。
- **新增国际版 `HTTP 429 / 14017` 按需自动激活（Python + Go 双内核）**：仅在国际版触发 `429 / 14017`（试用未激活）时自动走注册地区完善与海外试用激活链路并领取一次性试用包（默认 `SG`，可通过 `WB_INTL_ACTIVATE_REGION` 覆盖，同账号 10 分钟冷却、单请求最多重试 1 次）。
- **修复 Go 网关拒绝 WorkBuddy Code 5.0.0 新版消息级字段（关闭 #220）**：`protocolChatMessageHints` 放行并剥离 `rootRequestId`、`acpCanonicalPromptContent`、`rawUsage`、`agentMessageCount`、`lastStepInputTokens`、`lastStepOutputTokens`、`lastStepCachedInputTokens`、`startsNewUserRequest` 8 个本地追踪字段，避免透传上游。
- **账号表与面板交互大幅优化**：
  - 状态列拆分为独立「**调用**」（可用/停用，支持点击表头排序）、「**状态**」（封禁/撞线/限流/冷却/保留积分等运行限制，悬停即显详尽信息）与「**恢复时间**」（展示最早恢复时刻并可排序），调整列顺序为 `调用 → 状态 → 恢复时间 → 任务 → 活动`（17 列，同步升级隐藏列偏好键 `wb.accounts.hiddenColumns.v4` 与 `SORT_COL_KINDS.accounts`）；
  - 停用改为**原地停用**（不再默认沉底）；
  - 修复多选复选框、全选与行操作按钮导致的滚动回退/弹顶/抖动，新增每页显示条数选择（`20 / 50 / 100 / 200 / 显示全部`）；
  - 账号「批量操作」栏与接入页「配置示例」均改为默认展开，并将「复制 Base URL」「复制 cURL」按钮常驻置于配置示例折叠块上方。
- **合入社区 PR #218 / #219 / #221（感谢 @daviesjoin-afk 与 @juersss）**：
  - `#218`（@daviesjoin-afk）修正 CodeArts OAuth 中转错误映射、重复回调幂等与多标签会话回退；
  - `#219`（@daviesjoin-afk）Go 内核 CodeArts 用量明细支持平均速度与消耗积分差值结算；
  - `#221`（@juersss）修复 Go 策略每 30 秒重建导致 `X-Conversation-ID` 随机变更、prompt 缓存概率性失效，并对齐 Python 会话亲和键继承。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.8.6.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.8.6.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.8.6-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.8.6-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.8.5 (2026-12-22)

- **账号表新增「入库时间」列（默认隐藏）**：位于「今日用量」与「操作」之间（第 14 列，`acct-col-added`），使用新偏好键 `wb.accounts.hiddenColumns.v3`（兼容迁移旧 `v2` 并追加隐藏该列）；点击「显示列」可开启，展示 `MM-DD HH:MM`，悬停查看完整秒级时间，按 `addedAt` 原始 Unix 秒级时间戳排序，补齐英/繁词条。
- **修复 Go 托管模式下华为云 CodeArts / 小浣熊缺少定时 token 保活（关闭 #208）**：`wb_scheduler.py` 允许 30 分钟 CodeArts 保活与 60 分钟小浣熊保活在 `WB_GO_PARENT=1` 托管模式下继续运行（Go 仅接管 WorkBuddy OAuth 续期，不覆盖第三方临时凭证）。
- **修复 Go 内核 CodeArts `/v1/models` 缺失模型元数据（关闭 #206）**：`wb_codearts.py` 的 `fetch_models()` 在调用 `wb_provider_catalog.save_models()` 时补齐 `metadata`（含 `maxInputTokens` / `maxOutputTokens` / `supportsImages` / `descriptionZh` / `credits`，缺失时回落 `_wb_catalog_limits`），与小浣熊及 Go `readProviderCatalogMetadata()` 对齐。
- **合入社区 PR #207 / #209 / #210 / #211 / #212 / #213 / #214（感谢 @CHEN-JINJIN 与 @chy007-fun）**：
  - `#207`（@CHEN-JINJIN）修复模型目录单/批量连通性测试缺面板 Token 报 `401`；
  - `#209`（@chy007-fun）在线 `/v3/config` 目录不再混入 `models[]` 已下架或无有效 `credits` 的模型；
  - `#210`（@chy007-fun）「网关模型清单」勾选约束 `/v1/models`、`/codex/models` 发现（有效 `X-Panel-Token` 旁路过滤）；
  - `#211`（@chy007-fun）`PriceRefresher` 启动补抓过期价格、首次失败 15 分钟内重试、未定价候选上限放宽至 8；
  - `#212`（@chy007-fun）Windows `pythonw` 无控制台父进程拉起的子进程增加 `CREATE_NO_WINDOW`，Go stderr 转发至 `proxy.log`；
  - `#213`（@chy007-fun）SQLite 账本 `Reader.readinto()` 容忍历史 JSONL 迁移留下的字节空洞，避免 `missing ledger event` 导致反复全表重扫；
  - `#214`（@chy007-fun）总览国际版/国内版积分卡片恢复「7天内到期 XX 积分」副行（无临期自动隐藏）。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.8.5.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.8.5.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.8.5-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.8.5-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.8.3 (2026-12-20)

- **修复总览页 `/?tab=overview` 请求列表 5 秒不自动刷新**：`recentRequestsVisible()` 改为按 `#recentRequestsSection` 实际所在页面容器（`#pageOverview` / `#pageGateway`）判定，同时兼容旧控制台布局，恢复第 1 页每 5 秒增量轮询，同时避免在无请求列表的 `/?tab=gateway` 模型目录页空跑轮询。
- **合入 PR #201：区分上游会话吊销与本地登录过期（关联 #199）**：统一 Python 与 Go 对明确吊销证据（`refresh token revoked` / `externalRevocation`，排除 `false`/`0`、HTML、5xx 及单纯 `12153` / `invalid_grant`）的判定与脱敏摘要；修复 Go 刷新吊销后重启误恢复、在途旧成功回包覆盖吊销标记及积分明细切号竞态；账号页与积分明细明确提示「会话已吊销」，并在国内版选择 `CLI` 或加入自动切换时显示风险提示。
- **合入 PR #200：可选开启 Go 网关 `403 / 11140` 自动停用账号**：新增环境变量 `WB_GO_DISABLE_ON_11140=1`（默认关闭，保持 12 小时冷却）；Go 托管面板下收到国内/国际版精确 `HTTP 403` + `code=11140` 时跳过 `11-128` 抢救、立即终止本次请求并透出 `11140`，通过面板 `note_restricted()` 停用模型调用与定时任务，面板暂不可用时先持久化停用屏障至 SQLite 账本 `extra`。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.8.3.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.8.3.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.8.3-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.8.3-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.8.2 (2026-12-20)

- **修复双内核 `400 / 11133` 截断 `tool_calls` 问题**：Python 经典内核（`wb_classic_tools.py`）与 Go 原生内核（`deep_protocol_content.go`）均识别并剔除截断工具调用、配对 `tool` 结果及因此变空的 assistant 消息，同时保留仅含 `arguments` 的旧版 `function_call` 续片。
- **修复双内核 `400 / 11133 / 400001` 工具 JSON Schema `pattern` 校验失败**：Go 原生内核（`deep_protocol_tools.go`）补齐 `pattern` 规范化，将 `\uXXXX` / 代理对 / 裸代理码点转为 RE2 `\x{...}` 并用 `regexp.Compile()` 校验，编译失败或非字符串时移除该约束；Python 经典内核（`wb_classic_tools.py`）补齐 RE2 不兼容语法（前后瞻、反向引用等）检测与剔除，保留 `\\`、`\Q...\E` 与字符类内字面量。
- **补齐 Go 原生内核 `11-128` 分级内容抢救（完成 Issue #190 全部 6 项）**：新增 `deep_rescue.go` 并接入 `deep_engine.go` / `native_transport.go`，支持 Stage 1–3（`split_system` / `strip_system` / `neutral_minimal`）同号重试、30 分钟 TTL / 1024 条 LRU 缓存与过期/失效回退原样，`custom` 提示词模式自动退出；不污染原对象、独立于换号预算、不影响结算。
- **合入社区 PR #194 / #195 / #196 / #197 / #198 / #182（含审查与安全加固）**：
  - `#194` SQLite 查询计划、看板汇总与日志批写优化（修复尾块拼接与索引查询边界）；
  - `#195` 经典内核 SSE 流式编解码与泄漏过滤优化；
  - `#196` 出站连接池、图片格式判定与配置/面板缓存优化（加固状态键与缓存读取）；
  - `#197` 控制台表格回流风暴、首屏阻塞与轮询重绘优化（保留 14 列布局与列宽修复）；
  - `#198` 新增可选「水墨布局」，并与「传统布局」「新导航布局」（默认）组成三套并列布局；「黑白」拆分为独立配色选项（支持浅色/深色/跟随系统）；
  - `#182` 小浣熊网关每日积分领取、面板按钮与定时任务（解决 Issue #159，补充路径穿越防护与输出目录创建）。
- **控制台交互与界面优化**：全部 40 处原生浏览器 `confirm`/`alert`/`prompt` 替换为统一站内弹窗 `<dialog id="wbModalDialog">`（国内版导入后两个任务提示合并为双勾选单弹窗）；右上角语言切换改为下拉菜单（简体中文 / 正體中文 / English），与主题菜单双向互斥；收起重复的顶栏「默认出口」切换及新导航布局顶栏视图切换（水墨布局仅保留总览标题栏切换）；总览「网关默认出口」卡片改为简约 2×2 渠道直选按钮（当前出口绿色高亮，其余中性灰描边，去掉重复大字标题）。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.8.2.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.8.2.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.8.2-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.8.2-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.8.1 (2026-12-19)

#### v2.8.1

- **默认启用轻量结算模式（不锁死）**：严格未决锁模式开关 `strict_settlement` 默认关闭——上游中途断流/未返回 usage 时**不会**把网关锁成 503，仅记一条不阻断请求的 `go_usage_review` 供面板核对，当次返回 502，后续请求照常放行（仅真正的 SQLite 存储/完整性故障才阻断，瞬态 `SQLITE_BUSY` 会先自动重试 3 次）；`?key=` 查询参数现在也可走原生路由；鉴权校验先于结算锁返回 401，免费模型不受结算锁阻断（且以实时目录价格为准）。
- **新增 `GET /codex/models` 接口**：为 Codex 客户端提供独立模型清单。
- **新增「当日到期积分硬优先」开关**：默认关闭；开启后存在今日到期积分包时按到期时间从早到晚集中消耗，保留冷却/并发/日限额保护。
- **新增「出站提示词双向脱敏」**：Python 与 Go 双内核同步支持请求/响应脱敏与白名单放行。
- **模型页新增批量连通性测试**：支持并发测试与中止。
- **小浣熊（Raccoon）12 月更新对齐**：`hourly_limit` 默认改为 0（关闭）；`200009` 登录态失效与 `1000007` 余额不足业务码识别；每日积分校验跳过 `points <= 0` 并优先 `created_at`；Kimi-K3 采样参数预修正；内容审核业务码归类为 `content_blocked` 返回 400 不冷却账号；控制面认证携带 `X-Client-Device-ID` 且聊天路径严格剥离。
- **华为云 CodeArts 12 月更新对齐**：移除已下线的福利种子模型（`deepseek-v4-flash-0731`、`deepseek-v4-pro-0813`）；补充参数错误识别并拒绝 `top_p <= 0`；CloudWAF 拦截不冷却/不轮换账号；Go 侧补齐模型名归一、9.5 MiB 图片前置拦截与 `max_tokens` 前置钳制。
- **合入社区 PR #193/#192 与 Issue #190 改进（轻量兼容版）**：`/v1/messages` 支持顶层 `effort`（兼容 `thinking.type="adaptive"`）、放宽消息级 `cache_control` 与未知子键、支持空 `cch=;` 计费头清洗（大小写无关）；保留仅含 `arguments` 的旧版 `function_call` 续片（Go + Python）；WorkBuddy `429+6004` 模型上限冷却持久化至 SQLite `extra`（轻量模式 best-effort 不锁全局，支持旧 `limit-events.jsonl` 幂等迁移与尾换行补齐）；`403/11140` 整号冷却 12h、`401`/`dial_error`/`header_timeout`/无正文 5xx 支持未输出前切号；`unexpected_status` 不再入 `unresolved`；瞬态 `SQLITE_BUSY` 在 `ledger.writeLocked` 内短退避重试且不毒化 `storageFault`；SSE 顶层 `credit` 严格校验数值并独立判断 token usage 缺失。
- **控制台与账号导入修复**：支持单账号 snake_case（Cockpit 格式）国内版导入（含 `auth_raw.domain`）；拆出独立「任务」列（14 列布局）、活动改用横排短标签、补齐内容最小列宽与表头居中并修复冻结列/隐藏列宽与排序索引；修复 `#gwReview` 按钮初始文案与纯待核对提示语义；隐藏列偏好键升版为 `wb.accounts.hiddenColumns.v2`。
- **修复 `_scan_daily_usage` 旧状态字典缺少 `requests/ok_tokens/cached` 键导致的 `KeyError`**，并在 `release/portable.txt` 补齐 `wb_redact.py`。

#### 下载说明

- `WorkBuddy2API-windows-x64-v2.8.1.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.8.1.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.8.1-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.8.1-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.8.0 (2026-12-19)

- `#186` / `#187` **修复 Go 内核统一模型对外名被 API Key 模型准入误拒**：API Key 的 `models` 白名单同时匹配客户端请求的统一对外名与解析后的真实模型 ID，并补充请求列表 `unified_name` 标记。
- `#180` **小浣熊每日积分改为只探测，停用错误的首登奖励签到路径**：保留已有 `daily_grant` 账单主判定（已验证对现有账号准确）；没有当天账单时读取 `setting_info.daily_point_claim`，`claimed` 作为补充确认、`claimable` 显示「待领取 / 需官方客户端人机验证」。不再从每日流程调用桌面/移动一次性 `login/points/grant`，也不伪造或代提交 `daily-claim`。定时日志、账号操作和设置开关改为「探测 / 待领取 / 未到账」，不再声称网关已代签到。
- `#188` **修复 Go 内核小浣熊与 CodeArts 的 Codex 工具转换**：`/v1/responses` 携带 `namespace` / `custom` 工具时复用公共工具映射与返回事件转换，解决返回 400 的问题。
- `#189` **Go 内核记录 WorkBuddy 6004 额度耗尽事件**：将有效重置时间（晚于当前且 ≤ 7 天）的 HTTP 429 `6004` 额度事件写入 `limit-events.jsonl`，与 Python 看板 `/usage/remaining` 兼容。
- `#185` **修复 Go 内核 `[WARN] Go usage/policy update failed` 持续刷屏并补齐诊断信息**：修复 `UsageObserver.observe()` 中误引用未定义变量 `app` 导致 Go 结算事件回放抛 `NameError` 的问题（改为 `self.p.apply_credit_to_account`）；日志打印具体异常信息，`_admin()` 非 200 错误附带 HTTP 状态码与响应片段，Go `/policy` 拒绝时记录具体原因。
- `#184` **放宽 Go 内核 `/v1/messages` 对 `speed` 与 `context_management.edits` 的校验**：支持 Claude Code CLI 2.1.332 发送的 `speed: "fast"` 及非空 `context_management.edits`（仅校验字段类型并避免透传上游），解决全量 400 问题。
- `#183` **修复 Go 内核凭证刷新时约 1 秒的 `503 admission denied` 竞态并区分小时限额 429 文案**：当候选账号凭证文件刚被改写导致快照失效时，立即触发一次重载并在首轮 `AcquireLive` 短暂等待新 policy 发布（最长 1.5s）；全部候选账号仅因滚动 1 小时调用预算被拦截时返回 `hourly limit reached (retry after Xs)`。
- `#179` **补齐小浣熊不可关闭思考模型的边界兜底与 `level_4` 映射**：目录中 `can_disable=false` 的模型（如 `sn-minimax-m4`、`sn-glm-5-4` 等 7 个）在收到 `off` / `none` / `thinking.type=disabled` 时自动回落至目录最低非关闭档（默认 `level_1`），含 `level_4` 与 `level_5` 的模型将 `high` 映射为 `level_4`、`max` 映射为 `level_5`（Python + Go 双内核同步）。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.8.0.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.8.0.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.8.0-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.8.0-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.7.9-build.1 (2026-12-18)

底包更新至 22.0.0，无功能变更

---

### 2.7.9 (2026-12-18)

- `#179` **小浣熊思考档位适配**：支持官方 `params.raccoon_thinking` 与通用 `reasoning_effort` → `raccoon_thinking_level`（`off`/`low`/`medium`/`high`），并在模型目录与 Go `/v1/models` 元数据中补充支持档位与默认档位，解决无法关闭或调节小浣熊深度思考的问题。
- `#176` **历史价格时间线定期压缩**：`wb_pricing.compact_timeline()` 在写入与定时巡检时自动将过往日期的价格事件原子压缩为每个模型每日一条快照（保留 `.bak` 备份并通过回放自检），避免长期运行后 `pricing-timeline.jsonl` 体积膨胀。
- `#174` / `#172` / `#173` **后台线程命名与大跨度 `/usage` 汇总让路**：Linux 下通过 `prctl(PR_SET_NAME)` 同步底层 OS 线程名便于 `top -H` / `ps -L` 定位；大跨度归档汇总加入自适应定时让路（cooperative yield）与阶段进度日志，降低高负载下对请求线程的 GIL 抢占。
- `#169` **便携版更新下载代理与断线重试**：`wb_update_portable` 自动复用已配置的更新代理槽，并在下载瞬断或连接异常时自动重试，提升弱网与代理环境更新成功率。
- `#168` **Go 网关兼容 CodeBuddy CLI 客户端字段**：Go `/v1/chat/completions` 路由放行 CodeBuddy CLI 扩展提示字段，消除客户端请求误报 400。
- **CodeArts / 小浣熊账号页对齐 WorkBuddy 版式（#171）**：两张账号表统一 13px 字号 / 11px 表头与列宽，支持「显示列」弹窗持久化和批量操作，收拢活动状态/错误截断/悬浮全文及表头排序。
- **小浣熊（Raccoon）完整客户端指纹与账号级风控保护（#171）**：Python 与 Go 统一携带桌面端 `@raccoon/office-desktop`、`X-Stainless-*` 与会话/轮次头并去除控制面 `X-Client-Device-ID`；新增滚动 1 小时调用预算（默认 40 次/小时，可用 `WB_RACCOON_HOURLY_LIMIT` 调整），`200108`/`200109` 账号级风控后 Go/Python 同步整号冷却停手（4h/12h）。
- **取消已停发的国际版每日活跃任务**：配合上游已切换为客户端每日签到的积分规则，移除国际版每日活跃任务与相关调度，保留国际版每日签到。
- **管理面板「智能体」入口暂时下线提示**：点击「能力与任务 → 智能体」及顶部导航智能体入口时弹出暂时下线提示弹窗。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.7.9.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.7.9.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.7.9-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.7.9-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.7.8 (2026-12-17)

- `#163` 修复 Go 原生内核 `/v1/responses` 入参校验过严导致 Codex CLI 多轮历史报错 400 的问题：支持 `reasoning_text`、缺 `text` 的 `summary` 条目、空 `input_text`、`refusal`、响应内容块容错、`role: "function"`、空 `input` 的 `custom_tool_call`、`agent_message`、`local_shell_call` / `shell_call` / `web_search_call` / `file_search_call` / `code_interpreter_call` / `mcp_call` / `mcp_list_tools` / `item_reference` 回执（且不再清空后续 `function_call` 前的 `pending` 推理内容），并放宽 `include`、`stream_options`（`include_usage` / `include_obfuscation`）、`presence_penalty`、`frequency_penalty`、`conversation`、`max_tokens: 0` 等字段。
- `#162` 补充 `glm-5.4` 上下文窗口与默认档位元数据，放宽 Go 网关对 GLM 常见字段（`thinking.clear_thinking`、`thinking.type="adaptive"`、`enable_thinking` 与 `thinking`/`reasoning_effort` 共存、空串 `reasoning_effort`）的协议校验。
- `#161` 修复账号重新登录及导入合并时未显式携带备注等字段会覆盖清空已有配置的问题：在 `AccountPool.add()` 与 `normalise_import_row()` 中完整保留并传递 `note`、`group`、`weight`、`disabledModels`、`poolScope` 与 `proxySlot`。
- `#165` / `#166` 修复 `/usage` 价格时间线摘要重复全量计算与卡死/高 CPU 线程问题：`_object_digest()` 扩展至 512 槽位 LRU 并为长列表按行缓存紧凑 JSON（保持逐字节一致的 SHA-1），`_pricing_inputs()` / `_pricing_timeline_digest()` 增设记忆与锁保护，`pricing-timeline.jsonl` 后续变更写入紧凑 `delta` 行；`usage_snapshot()` 改为单飞去重 + 有界后台异步刷新（`ttl > 0` 最多等待 `_SNAP_STALE_WAIT = 2.0s`，超时即放行旧缓存避免阻塞请求线程，同时保持 `_json_cached` ETag 语义）。
- `#164` 优化大请求体内存与延迟：`prompt_fingerprint()` 改为单遍流式 SHA-256（消除对 `msgs` 与 `msgs[:-1]` 的重复全量序列化），`_read_payload()` 支持有界 `Content-Encoding: gzip` 解压并直接基于 `bytes` 解析 JSON。
- `#167` 优化面板 5 秒全局轮询：将 `applyAllTableSorts(true)` 限定为只扫描当前激活页（`.main-page.active table`），并在切换页签时立即补齐表格排序。
- 精简重写中英文 README（移除旧版与冗余说明，开头补充 `ardeyouxipianyi/workbuddy2api-hub` 原作者延续开发与赞助联系方式）。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.7.8.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.7.8.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.7.8-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.7.8-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.7.7-build.1 (2026-12-17)

Dockerfile + rootfs 维护
- fix(workbuddy2api-hub,s6): adapt v2.7.7 layout/gateway and halt container on S6 permanent failure

---

### 2.7.7 (2026-12-16)

- 优化升级向导与「设置 → 网关内核」文案：移除引导迁移至独立 Go 仓库的外链，清晰标注 Python 经典内核（稳定 · 推荐）与 Go 原生内核（性能好，仍可能存在少量 Bug、稳定性不如 Python）的定位差异，两者共用账号、配置与 SQLite 账本并支持随时切换。

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.7.7.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.7.7.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.7.7-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.7.7-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.7.4 (2026-12-16)

#### WorkBuddy2API-Hub v2.7.4

本版同步维护 Python 和 Go 两套内核。继续使用本仓库的用户可以保留现有镜像名称和数据挂载。

### 升级前请先备份

- 等待在途请求结束，先停止网关，完整备份账号、配置、用量账本及自定义数据目录。不要让两个实例同时写入同一份数据。
- 首次出现内核选择框时，按实际运行状态确认。已在 Beta 4 确认过的浏览器可能不会再次提示。检测失败可以重试，当前内核与下次启动选择分开显示。
- 使用统一启动器且未锁定内核时，Go 切换到 Python 会等待请求结束并重启。切回 Go 需要兼容的 SQLite 账本，保存后请手动重启。环境变量 `WB_GATEWAY_ENGINE` 可锁定内核。
- 如需回退到原项目 [v2.6.1](https://github.com/niyouqianma/workbuddy2api-hub/releases/tag/v2.6.1)，无需先切换到 Python。请先核对未决账单，并在备份副本上验证。

### 本版更新

- 修复 Go 侧零值覆盖缓存命中数的问题，统一 Chat、Responses 和 Messages 的缓存统计。修复对新请求生效，不回填历史数据，也不改变上游的实际扣费。
- 临期优先调度综合考虑有效期窗口内多个积分包的余额与到期时间。模型目录支持多出口、双语备注、能力及上下文信息，用量记录补充推理强度。
- 可选的余额自动刷新默认关闭。设置 `WB_CREDIT_AUTO_SYNC=1` 并重启后生效。CodeArts 和小浣熊请求中带 ≈ 的积分是按余额差值分摊的估算，单独保存，不影响原始账单或配额。
- 改进 WorkBuddy 上游诊断、CodeArts 与小浣熊错误处理，增加 SQLite 连接阻塞防护，修复 Windows 看板打包遗漏。特定环境下的 SQLite 原生锁等待及网络故障仍需结合现场日志排查。
- 补齐 Responses 工具命名空间兼容和可选的语音流式输出。详见[完整更新记录](https://github.com/niyouqianma/workbuddy2api-hub/blob/v2.7.4/docs/CHANGELOG.md)。

### Docker · Linux amd64 / arm64

```yaml
image: ghcr.io/niyouqianma/workbuddy2api-hub:v2.7.4
```

保留原有端口、密钥与挂载。如果使用 `WB_IMAGE`，请更新该变量。镜像由发布事件触发构建，待[镜像工作流](https://github.com/niyouqianma/workbuddy2api-hub/actions/workflows/docker-publish.yml)完成后执行：

```sh
docker compose pull wb-proxy
docker compose up -d --no-build wb-proxy
```

### English

WorkBuddy2API-Hub v2.7.4 includes live engine detection, cache accounting fixes, multi-package expiry scheduling, model descriptions, provider diagnostics and SQLite stall protection. Optional balance refresh uses `WB_CREDIT_AUTO_SYNC=1`. Values marked ≈ are estimates and do not affect billing. Back up all data before upgrading. Keep existing mounts and never run two writers against the same ledger.

[Source 1abde83](https://github.com/niyouqianma/workbuddy2api-hub/commit/1abde83d6734997d4a1069e894a973d8a3cf8df1) · OpenWrt r4

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.7.4.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.7.4.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.7.4-4_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.7.4-r4.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.7.3 (2026-12-16)

- M21–M30 增加独立网关断流恢复和用量待核对记录。配置读取遇到并发写入时短暂重试，失败时拒绝推理。 - 支持追加提示词、推理档位映射、统一模型、指定账号路径、会话黏性、出口回退及可选的临时错误重试。 - 增加 Completions 文本接口、Messages 本地 Token 估算、Responses 摘要压缩和命名空间工具映射。旧版 Completions 客户端应读取 choices[].text。 - 面板展示策略状态和待核对笔数。带面板启动时 Web 工具复用 Python 服务，仍须 API Key。媒体辅助接口支持目录、任务、余额和本地 PNG 裁切。 - 已知限制包括远程文件、托管工具和音频输入。Token 数为估算值，不能用作账单。  - 合并 #127（#124）在 Go 原生网关补齐 Python 的 11-128 渠道指纹清洗，覆盖 DSH、Claude Code、Codex CLI、TraeCode、OhMyOpenCode 提示词、计费归因头与工具描述，并支持 `WB_PRESERVE_REQUEST_CONTRACT` 与 `WB_SANITIZE_LOOSE_BILLING`（修复 #126）。 - 修复 Go 独立内核国际版默认把免费 `deepseek-v4.1-flash` 强制改写为付费 `deepseek-v4.1-flash-sg` 的计费问题（#125）。 - 兼容 Codex CLI `/v1/responses` 请求体中的 `client_metadata` 与被动 `web_search` / `web_search_preview` 工具声明（#120）。 - 将 Python 与 Go 的小浣熊（Raccoon）默认 `User-Agent` 统一替换为与 `@raccoon/office-desktop` 一致的桌面客户端 UA（支持 `WB_RACCOON_USER_AGENT` 覆盖），解决 `200109` 拦截（#122、#111）。 - 在 SQLite 主账本、`POST /settings/gateway/clear-unresolved` 及网关内核面板新增「核销未决账单并解锁」操作，用于核对后解除 `hybrid_unresolved` 引发的 503 锁定（#119）。 - 修复经 HTTPS 反向代理访问面板时，升级向导与内核接口把 `https://` 同源请求误判为跨站 403 并触发前端退登录死循环的问题（#132）。 - 补齐 Go 网关 `hy4std`、`hy4flash`、`hy4flash-free`、`minimax-m4`、`glm-5.4` 等近期模型，并支持读取 `catalog/product-config-{cn,intl}.json` 动态合并新增对话模型（#130）。 - 用量面板「撞线样本」默认折叠为按 `(出口, 模型)` 聚合的摘要行（显示组数/条数与范围），点击可展开逐条样本，「复制为征集格式」保持原样（#131）。 - 合并 #128、#118 的异常结束与超时处理。读取上游超时设置，区分首部超时和响应中途断流。异常结束时尝试保留尾部用量。 - 合并 #112 的旧账本兼容。清除行首空字节，跳过已换行的损坏记录并保存跳过数量。若末行残缺未写完，或一个来源只有损坏记录，则中止转换。转换前请备份原始数据。 - 合并 #121、#123 的客户端参数兼容。Chat 接受布尔型 store 提示，不提供云端持久化。Responses 仍执行本地历史策略。 - 合并 #113–#116 的请求大小、可选裁剪、CodeArts 上下文保护、自动出口与本机面板免密。新开关默认关闭，详见 README。  ### English Highlights

- **Go Autonomous Gateway (M21–M30) & 11-128 Sanitization**: Merged PR #127 (#126) for full client fingerprint sanitization (DSH, Claude Code, Codex CLI, TraeCode, OhMyOpenCode), added Completions / Responses / Messages compatibility (`store`, `prompt_cache_retention`, `truncation`, `service_tier`, `safety_identifier`, `client_metadata`, passive `web_search*`, namespace tools), upstream timeout config support, and pre-header/mid-stream disconnect isolation (#117, #119, #120, #133).
- **Intl Free Model Billing & Dynamic Catalog**: Stopped rewriting free `deepseek-v4.1-flash` to paid `-sg` by default when directly available in the intl catalog (#125); added `hy4std`, `hy4flash`, `hy4flash-free`, `minimax-m4`, `glm-5.4`, etc., and enabled dynamic merging from `catalog/product-config-{cn,intl}.json` (#130).
- **Raccoon Client Headers**: Replaced `workbuddy2api-hub-raccoon/1.0` in both Python and Go with a desktop Electron Windows `User-Agent` matching `@raccoon/office-desktop` (overridable via `WB_RACCOON_USER_AGENT`) (#122, #111).
- **Ledger & Panel Fixes**: Added `ClearUnresolved` / `POST /settings/gateway/clear-unresolved` with a **"Clear unresolved & unlock"** panel button (#119); allowed HTTPS same-origin upgrade wizard requests behind reverse proxies to fix the logout loop (#132); collapsed remaining-usage cap samples into per-`(realm, model)` expandable summaries (#131).

<!-- release-download-block --> ## 下载说明  - `WorkBuddy2API-windows-x64-v2.7.3.zip`   - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。  - `workbuddy2api-hub-v2.7.3.zip`   - 通用便携版（Python 源码 + 看板 + 启动脚本）   - Windows / macOS / Linux   - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+   - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge   - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go   - 解压后使用对应平台的启动脚本  - `workbuddy2api_2.7.3-1_all.ipk`   - OpenWrt 的 opkg 系安装包   - 适用于对应受支持的旧版 OpenWrt 路线  - `workbuddy2api-2.7.3-r1.apk`   - OpenWrt 25.x+ 的 apk-tools 安装包  - `SHA256SUMS`   - Release 资产的 SHA-256 校验值

---

### 2.7.2 (2026-12-15)

- Go Chat 接口兼容 DSH 所用 pi-ai 1.10.0 发送的 `store: false`。Chat 和 Responses 支持 `prompt_cache_retention` 缓存提示，修复这些参数导致的本地 400（感谢 [#121](https://github.com/niyouqianma/workbuddy2api-hub/pull/121) 的反馈）。
- 修复 SQLite 同时限制保留天数和条数时可能误删近期明细的问题。清理提交前核对明细条数、请求数、Token 与积分，差异会触发回滚。已在旧版本中丢失的记录需要从备份恢复。
- Go 的 API Key 准入和预扣、Python 的累计积分统计均计入归档消费。升级后部分 Key 的剩余额度可能降低，请核对用量。
- 本地额度不足、媒体预算限制不再导致共享上游账号误冷却。区分 Go 请求校验和上游 HTTP 400，修复 Responses 输入消息未应用自定义系统提示词的问题。
- 修复离线转换成功后仍显示旧升级向导的问题。补齐 OpenWrt 的 python3-logging 依赖，并兼容缺少该模块的旧安装。
- 升级前请停服备份。如遇客户端兼容问题，可先切换到 Python 内核，详见 [README 回退指南](https://github.com/niyouqianma/workbuddy2api-hub/blob/v2.7.2/README.md#go-内核无法使用时如何回退)。

#### 选择安装包

- **Windows x64 首次安装**，请下载 [整理版](https://github.com/niyouqianma/workbuddy2api-hub/releases/download/v2.7.2/WorkBuddy2API-windows-x64-v2.7.2.zip)，完整解压到新目录。请保留 internal 文件夹。
- **原版覆盖升级、macOS 或 Linux**，请下载 [标准包](https://github.com/niyouqianma/workbuddy2api-hub/releases/download/v2.7.2/workbuddy2api-hub-v2.7.2.zip)。原有启动脚本继续可用。
- **Docker**，保留原来的卷、端口和密钥，使用 `ghcr.io/niyouqianma/workbuddy2api-hub:v2.7.2` 或 `:latest`。镜像在发布后构建，请先确认拉取成功。

- 如果 Go 无法使用，优先切回 Python。恢复旧版程序时请使用配套备份，推荐 v2.6.1。v2.4.1 适用于旧 JSONL 数据。

#### 升级向导提示

成功切换后需要重新登录，看到“升级成功”请关闭报告。如果已使用 SQLite，面板首次加载时偶尔会显示“账本检查失败”。请等面板加载完毕后刷新一次，确认检查通过再继续。持续失败时请保留数据和备份，暂停转换并检查日志。不要删除账本或反复发起转换。

#### English

Protect recent records during SQLite pruning, count archived spend toward cumulative key quotas and keep local budget errors from affecting shared accounts. Improve pi-ai request compatibility, Responses prompts, offline migration and OpenWrt packaging. Back up before upgrading. Existing archived spend may reduce remaining balances. Records previously lost require a backup. If SQLite preflight fails on first login, wait for the panel to finish loading and refresh once. Keep your backup and stop if the failure persists.

<!-- release-download-block -->
#### 下载说明

- `WorkBuddy2API-windows-x64-v2.7.2.zip`
  - Windows x64 整理版，解压后运行 WorkBuddy2API.exe，自带 Python 运行时。

- `workbuddy2api-hub-v2.7.2.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - Windows x64 自带运行时，macOS / Linux 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.7.2-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.7.2-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.6.1 (2026-12-14)

- **纯 Python 标准库 SOCKS5 代理隧道支持**（[#99](https://github.com/niyouqianma/workbuddy2api-hub/issues/99)）：
  - 新增 [`wb_socks5.py`](../wb_socks5.py)，零第三方依赖完整实现 RFC 1928/1929 SOCKS5 与 `socks5h://` 远端 DNS 解析，支持无认证与用户名/密码认证及 IPv4/IPv6；已接入全出口账号代理测试与请求链路并纳入便携包清单。
- **Token 刷新 401 诊断保留与批量刷新节流**（[#92](https://github.com/niyouqianma/workbuddy2api-hub/issues/92) / [#89](https://github.com/niyouqianma/workbuddy2api-hub/issues/89)）：
  - [`wb_accounts.py`](../wb_accounts.py) 在 `Account._refresh_locked()` 遇到 `HTTPError` 时完整提取上游响应体与 `WWW-Authenticate` 响应头写入 `lastAuthError` / `lastErrorDetail`，准确识别 JSON 体内的 `invalid_grant` 吊销状态并过滤无挑战头的裸 HTML 401 误杀。
  - [`wb_proxy.py`](../wb_proxy.py) 为手动批量 `/accounts/refresh` 补齐账号乱序与随机间隔延时（按原序返回结果，单账号刷新仍即时响应）。
  - [`wb_scheduler.py`](../wb_scheduler.py) 定时巡检改为仅在相邻真实上游动作间延时，跳过无操作账号的空等。
- **正文响应超时与无正文两段重试**（PR #103）：
  - 新增 `upstream.body_timeout_seconds` 配置与无正文自动两段重试，看板展示 `auto_retry` 徽章，修复详情弹窗模型展示并适配 SQLite 主账本。
- **媒体任务保留积分硬下限**（PR #106）：
  - `media_budget_ok()` 按 `余额 - 本次预估 >= 保留积分` 判定，防止单次高消耗媒体任务打穿保留线。
- **互备模型命中显示对外名**（PR #104）：
  - 最近请求列表与详情弹窗展示 `unified_name` 徽章。
- **账号列表排序跨自动刷新持久化**（PR #101）：
  - 后台轮询自动刷新保留用户选择的表头排序，并保持分页模式防护。
- **全量测试**：**383 个套件：289 个 Python + 94 个 JS，383 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.6.1.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.6.1-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.6.1-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.6.0 (2026-12-13)

#### v2.6.0 升级说明

**升级前请导出全量备份，保留旧版程序，并确认账号目录和整个用量目录已持久化。** 请停止共用数据目录的其他写入进程，为转换预留磁盘空间。

- 新安装默认使用 SQLite 主账本，账号和系统配置仍使用 JSON。未选择存储方式的旧实例登录后可选择转换，已启用 SQLite 索引的实例启动时自动转换。旧版备份导入时可选择同时转换。
- 全量备份 v2 包含 SQLite 在线快照。回退旧程序需恢复升级前备份，转换后的新增记录不会回写旧备份。请妥善保管包含敏感数据的原文件和备份。
- 用量页复用小时和每日汇总，切换范围优先展示近期结果。首次升级或恢复后会在后台建立汇总。修复「所有出口」下积分换算失败。
- 新增实时 RPM、TPM 和聊天并发，支持快捷搜索、自定义账号列、请求详情和手机简洁视图。
- Docker 固定版本镜像为 `ghcr.io/niyouqianma/workbuddy2api-hub:v2.6.0`，发布后由 Actions 构建。

[完整更新记录](https://github.com/niyouqianma/workbuddy2api-hub/blob/v2.6.0/docs/CHANGELOG.md)

#### Upgrade notes

Export a full backup before upgrading. Persist both the accounts and usage directories. New installations use SQLite by default. Existing indexed installations migrate at startup. Other legacy installations can opt in from the dashboard or during restore. Older versions require a pre-upgrade backup and cannot read v2 snapshots. This release also improves analytics, fixes credit conversion across all regions, and adds live gateway metrics and dashboard controls.

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.6.0.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.6.0-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.6.0-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.5.4 (2026-12-12)

- **修复小浣熊管理接口透传上游 `401` 导致误退出 Web 控制台登录**：
  - [`wb_proxy.py`](../wb_proxy.py) 将 `_raccoon_admin_error()` 对上游小浣熊凭证失效（`wb_raccoon.RaccoonAuthError`）的响应状态码从 `401` 调整为 `502`（与 `_codearts_admin_error()` 及转发链路一致），避免前端 `postJSON()` 将上游账号失效误判为面板会话过期而触发 `panelSessionLost()` 踢出登录；并在 [`tests/_test_raccoon_native.py`](../tests/_test_raccoon_native.py) 补充回归用例 `test_12_admin_auth_error_returns_502_not_401`。
- **全量测试**：**375 个套件：284 个 Python + 91 个 JS，375 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.5.4.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.5.4-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.5.4-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.5.3 (2026-12-11)

- **小浣熊账号页全量管理能力对齐国内版/国际版**：
  - [`wb_raccoon.py`](../wb_raccoon.py) 新增持久化字段 `group`、`weight`（`1..100`）、`reserve_credits`、`disabled_models`，并将保留积分停派（`reserve_hit()`）、模型级禁用（`disabled_models`）与加权分发（`weight`，完整保留会话粘性 Sticky Affinity）接入 `RaccoonPool` 选号主路径。
  - [`wb_proxy.py`](../wb_proxy.py) 新增 `/raccoon/accounts/set-all`（支持按选中 `uids` 或按 `group` 批量启用/停用）、`/raccoon/accounts/export` 以及 `/raccoon/accounts/{group,weight,reserve-credits,disabled-models,delete-batch,test-all,auto-assign-slots}` 等管理接口，并在签到/积分刷新/保活接口支持按 `uids` 批量操作。
  - [`dashboard.html`](../dashboard.html) 小浣熊账号页补齐积分堆叠/临期徽章/明细查询、双行操作栏、全选/勾选批量启停与删除、可折叠标题栏、搜索/状态/分组/错误筛选栏、分页与表头排序、用量列（接入 `/usage/by-account`）、权重/保留积分/禁模/分组与自动分配代理槽位、停用账号概览表及英/繁双语翻译（[`tests/_test_raccoon_native.py`](../tests/_test_raccoon_native.py)、[`tests/_test_raccoon_ui.js`](../tests/_test_raccoon_ui.js)）。
- **总览请求列表上限与明细保留归档策略（防大数据量卡顿）**：
  - **请求列表上限**：[`wb_settings.py`](../wb_settings.py)、[`wb_proxy.py`](../wb_proxy.py)、[`dashboard.html`](../dashboard.html) 新增 `usage.recent_max_rows`（默认 `1000`，`0` 为不限，上限 `100000`），限制 `/usage/recent` 分页查询范围并在请求页提供切换选择器与上限提示；非请求子页自动跳过冗余 `/usage/recent` 轮询，并对筛选下拉项数设置上限与签名缓存，大幅降低渲染与 DOM 压力。
  - **明细自动归档修剪（保留汇总账本）**：[`wb_usage_io.py`](../wb_usage_io.py)、[`wb_proxy.py`](../wb_proxy.py) 新增 `usage.retention_days` 与 `usage.retention_max_rows`（默认均为 `0` 不裁剪），通过原子两阶段 O(1) 内存 `prune_usage_log()` 在修剪过期/超量原始明细前将其按小时聚合写入 `usage.jsonl.pruned.gz`，所有总览统计、趋势图、按账号用量与每日报表均无缝合算历史汇总；新增 `GET /usage/retention`、`POST /usage/prune`、每 6 小时自动归档任务与设置页「用量明细保留策略」卡片（[`tests/_test_usage_retention.py`](../tests/_test_usage_retention.py)）。
- **全量测试**：**375 个套件：284 个 Python + 91 个 JS，375 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.5.3.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.5.3-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.5.3-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.5.2 (2026-12-10)

- **小浣熊动态分布调度与 429 阶梯退避（保留会话粘性）**：
  - [`wb_raccoon.py`](../wb_raccoon.py) 将小浣熊单账号默认并发从 `5` 下调为 `2`，新增 `soft_cooldown_max_seconds`（默认 `600s`）并在设置页开放配置。
  - 在完整保留会话粘性（Sticky Affinity）的前提下，将池内选号改为按「并发负载比 + 零积分沉底 + 近 10 分钟 429 次数防乒乓 + 按剩余积分动态加权的 1 分钟请求密度（RPM）」综合排序；首次 429 优先仅冷却当前模型，连续触发后升级为整号指数退避冷却（±15% 随机抖动），并在 429 换号前加入短随机退避（`_rate_retry_backoff`）。
  - 顺带修复降并发后暴露的两个并发槽位问题：`_post_image()` 成功返回时补齐 `pool.release(acct)`，以及为 `RaccoonStream.close()` 增加幂等保护防止非流式场景二次扣减并发；[`dashboard.html`](../dashboard.html) 账号表同步展示 `模型冷却(N)` 徽章与 `1m: X次` 密度提示（[`tests/_test_raccoon_native.py`](../tests/_test_raccoon_native.py)、[`tests/_test_raccoon_ui.js`](../tests/_test_raccoon_ui.js)）。
- **小浣熊与新版账号页体验修复**：
  - [`dashboard.html`](../dashboard.html) 新版 UI 账号页顶部新增快捷切渠控件（`#nextAccountsRealmSwitch`），与网关页保持双向同步（[`tests/_test_accounts_realm_switch.js`](../tests/_test_accounts_realm_switch.js)）。
  - 拆分小浣熊「`+ 添加账号 (OAuth)`」与独立「`导入账号`」按钮，支持多选 `.json` 文件、嵌套结构与批量数组导入，不再误触发 OAuth 浏览器授权窗口。
  - 修正 [`wb_raccoon.py`](../wb_raccoon.py) 对上游 `/model_catalog` 的短名（`description`）与简介（`display_description`）字段映射以及 `default_model` 标记，并完善 `/v1/responses` 扁平 `tools` 与 `tool_choice` 归一化，修复传入上游报 HTTP 400 的问题（[`tests/_test_raccoon_routing.py`](../tests/_test_raccoon_routing.py)）。
- **签到瞬时重试与无状态 500 延迟刷新（[PR #94](https://github.com/niyouqianma/workbuddy2api-hub/pull/94)，感谢 [@Charlesmingquan](https://github.com/Charlesmingquan)）**：
  - [`wb_scheduler.py`](../wb_scheduler.py) 对国内版定时签到遇到瞬时错误（`请求处理中` / `稍后重试` / `Temporary failure` / `HTTP 429` / `timeout` / `超时`）增加 `5~10s` 单次退避重试，同时继续保留面板可配的账号间错峰延时（[`tests/_test_scheduler_checkin_retry.py`](../tests/_test_scheduler_checkin_retry.py)）。
  - [`wb_proxy.py`](../wb_proxy.py) 对无业务码 HTTP 500（`exc.code == 500 and code is None`）不计账号失败与冷却、换号继续并去重调度 60s 后后台 OAuth 刷新（跳过 API Key / 缺 RT / 已吊销账号，[`tests/_test_upstream_500_no_charge.py`](../tests/_test_upstream_500_no_charge.py)、[`tests/_test_egress_backoff.py`](../tests/_test_egress_backoff.py)）。
- **移除已下线 `hy3` 与每日活跃回退增强（[#97](https://github.com/niyouqianma/workbuddy2api-hub/issues/97)）**：
  - 从 [`wb_catalog.py`](../wb_catalog.py) 静态目录与 [`wb_proxy.py`](../wb_proxy.py) UI 排序移除已下线 `hy3`，收紧 `free_model_candidates()` 在高层目录产出候选后停止向下回落；在 [`wb_accounts.py`](../wb_accounts.py) 桌面腿与网页腿建会话（`_web_conversation_create`）统一支持 `code 11102` / `"service info not found"` 自动切下一个可用模型（[`tests/_test_hy3_retired.py`](../tests/_test_hy3_retired.py)）。
- **修复 Windows 版本回退误报备份不完整（[#96](https://github.com/niyouqianma/workbuddy2api-hub/issues/96)）**：
  - [`wb_update_portable.py`](../wb_update_portable.py) `backup_complete()` 放行合法 0 字节 `__init__.py` 包标记文件（如 `wb_webgateway/protocols/__init__.py`），恢复现有与后续 Windows 备份的回退按钮可用状态（[`tests/_test_update_rollback.py`](../tests/_test_update_rollback.py)）。
- **全量测试**：**374 个套件：283 个 Python + 91 个 JS，374 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.5.2.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.5.2-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.5.2-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.5.0 (2026-12-09)

- **商汤小浣熊（Raccoon）原生第四出口（默认关闭，`realm="raccoon"`）**：
  - 新增纯 Python 标准库模块 [`wb_raccoon.py`](../wb_raccoon.py) 并在 [`release/portable.txt`](../release/portable.txt) 注册便携打包清单，默认 `enabled: false` 不影响既有 `intl` / `cn` / `codearts` 出口。
  - **三种接入方式**：浏览器 OAuth 环回授权（`/auth/callback` 自动回跳或远端手动回调中转）、本机桌面端 `auth.json` 只读扫描脱敏预览与一键导入、以及凭证粘贴导入（支持完整 JSON、回调 URL、`ac_...` 授权码、裸 JWT 与 `refresh_token`）。
  - **认证与协议健壮性**：单飞 token 续期与 30 天 IAM 会话到顶检测（`session_capped`）、IAM `/iam/confirm`、`/devices_current_bind` 可信设备绑定（含 `100002` 已绑定识别）、`/model_catalog` 实时目录发现（含隐藏模型开关）、SSE 首帧预读拦截、`title` 转移至 `X-RACCOON-Title` 请求头（UTF-8 安全编码）、思考模型 `temperature` 剥离、`min_output_tokens` 兜底与 `max_tokens` 范围报错自动夹紧重发。
  - **多接口路由与生图/改图**：[`wb_proxy.py`](../wb_proxy.py)、[`wb_settings.py`](../wb_settings.py)、[`wb_realm_fallback.py`](../wb_realm_fallback.py)、[`wb_pricing.py`](../wb_pricing.py)、[`wb_scheduler.py`](../wb_scheduler.py) 全面接入小浣熊出口，支持 `/v1/models?realm=raccoon`、`/v1/chat/completions`、`/v1/responses`、`/v1/messages` 以及 `/v1/images/generations` 与 `/v1/images/edits`（`multipart/form-data`，自动尺寸夹紧至 `3840` / `3840x2160`），并支持跨出口互备回退、同名策略估价开关（`raccoon_pricing_estimate`）、自动保活与每日签到。
  - **看板 UI 与双语文档**：[`dashboard.html`](../dashboard.html) 新增小浣熊出口卡片、账号池管理、登录/导入与积分明细弹窗、「设置 → 小浣熊 (Raccoon) 接入」、互备模型表 `小浣熊` 列与 API Key 绑定选择器；[`README.md`](../README.md) 与 [`README_EN.md`](../README_EN.md) 同步更新用法并致谢 `rsfree/xhx2api` 与 `aimod-cc/Agent2API`（[`tests/_test_raccoon_native.py`](../tests/_test_raccoon_native.py)、[`tests/_test_raccoon_routing.py`](../tests/_test_raccoon_routing.py)、[`tests/_test_raccoon_ui.js`](../tests/_test_raccoon_ui.js)）。
- **兼容性与测试门禁修复**：
  - [`wb_proxy.py`](../wb_proxy.py) `_request_realm()` 兼容无 `.headers` 属性的最小测试桩，避免 `/v1/images/*` 测试报错。
  - [`tests/_test_logstore_idle_cache.py`](../tests/_test_logstore_idle_cache.py) 使用动态当前时间戳替代硬编码日期，避免 7 天保留窗口到期导致假失败。
- **全量测试**：**368 个套件：279 个 Python + 89 个 JS，368 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.5.0.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.5.0-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.5.0-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.4.5 (2026-12-07)

- **跨出口模型翻译、回退门禁、统计缓存与网关识别修复（[PR #83](https://github.com/niyouqianma/workbuddy2api-hub/pull/83)，感谢 [@DWDN](https://github.com/DWDN)）**：
  - 新增 `wb_settings.resolve_exit_model()` 与 [`wb_realm_fallback.py`](../wb_realm_fallback.py) 内存目录门禁（不于请求线程联网）：CodeArts 带 `-1017` 等后缀的模型 id 回退/切出口时通过「互备模型表」准确翻译，无明确映射的同名模型先验证目标出口目录。透传 API Key `allowed_accounts` 至每条开流分支；显式 `realm_fallback_chain` 与旧 `intl→cn` 隔离去重。
  - [`wb_proxy.py`](../wb_proxy.py) 保持上游 400/422 返回 HTTP 4xx 并附带原文、池空仍返 503，其余异常返 502；统一 `_stats_settings()` 快照签名，修改 `stats_model_aliases` 或 `codearts_pricing_estimate` 后无需重启即可刷新聚合与 ETag（[`tests/_test_exit_model_translation.py`](../tests/_test_exit_model_translation.py)）。
  - 新增 [`wb_gateway_runtime.py`](../wb_gateway_runtime.py) 与 `_GATEWAY_MODULE_READY` 标记统一运行时网关识别；[`dashboard.html`](../dashboard.html) 设置页新增「互备模型表」「跨出口回退与互备」「请求统计归并与 CodeArts 估价」配置入口，用量页新增显式出口筛选（[`tests/_test_exit_settings_ui.js`](../tests/_test_exit_settings_ui.js)）。
- **视觉接口图片格式兼容转换（[PR #84](https://github.com/niyouqianma/workbuddy2api-hub/pull/84)，感谢 [@Charlesmingquan](https://github.com/Charlesmingquan)，`image_format_policy` 默认 `auto`）**：
  - 新增 [`wb_image_format.py`](../wb_image_format.py)：基于 MIME + 文件魔数将 TIFF / SVG / AVIF / HEIC / HEIF / BMP / JP2 / ICO / TGA 转为 PNG / JPEG（BMP 纯 Python 转换，其余调用 ImageMagick/ffmpeg，含 32MB / 40MP / 超时防炸弹上限），失败返回 `415`；覆盖国际版、国内版（JSON / multipart）与 CodeArts 三出口，[`dashboard.html`](../dashboard.html) 媒体页新增「图片兼容」设置面板（[`tests/_test_image_format.py`](../tests/_test_image_format.py)、[`tests/_test_codearts_bmp_image.py`](../tests/_test_codearts_bmp_image.py)）。
  - 合入时将 [`wb_codearts.py`](../wb_codearts.py) `_normalize_bmp_images()` 接入 `wb_gateway_runtime.resolve_accounts_dir()`，使未设置 `ACCOUNTS_DIR` 环境变量时也能读取配置策略。
- **CodeArts 上游 5xx 如实透传 + 一次退避重试（[PR #85](https://github.com/niyouqianma/workbuddy2api-hub/pull/85)，感谢 [@Charlesmingquan](https://github.com/Charlesmingquan)）**：
  - 新增 `wb_codearts.CodeArtsServerError`，`open_chat()` 对上游 5xx（如 504 Backend timeout）仅做 1 次退避重试且不打账号冷却；[`wb_proxy.py`](../wb_proxy.py) `upstream_failure_response()` 与 PR #83 集成同时保留 4xx 透传与 5xx 原样透传并记录 `account_uid`（[`tests/_test_codearts_5xx_status.py`](../tests/_test_codearts_5xx_status.py)）。
- **余额保护冷却豁免 `0.00x` 免费模型（[PR #86](https://github.com/niyouqianma/workbuddy2api-hub/pull/86)，感谢 [@Gaykerwan](https://github.com/Gaykerwan)）**：
  - 账号触发 `429 / code: 14018` 或 `402` 进入 `balance_until` 余额保护停泊至 04:00 后，[`wb_accounts.py`](../wb_accounts.py) 与 [`wb_proxy.py`](../wb_proxy.py) 允许 `0.00x` 免费模型继续接单；若伪免费模型在 0 积分号仍返回 `14018`，则仅对该模型冷却至 04:00（[`tests/_test_free_model_reserve.py`](../tests/_test_free_model_reserve.py)）。
- **CodeArts 上下文窗口与 9.5 MiB 图片总量双重护栏（[PR #87](https://github.com/niyouqianma/workbuddy2api-hub/pull/87)，感谢 [@baimocn](https://github.com/baimocn)）**：
  - [`wb_codearts.py`](../wb_codearts.py) 新增 `_fit_context_window()`（含冷启动兜底 `_CONTEXT_FALLBACKS` 与按需压缩输出预留）与 `_check_image_budget()`（单请求 base64 图片总量超 9.5 MiB 提前返回明确 400 提示），提前拦住含糊的上游 400（[`tests/_test_codearts_context_window.py`](../tests/_test_codearts_context_window.py)）。
- **CodeArts 流中 `param is invalid` 改为可重试 `429`（[PR #88](https://github.com/niyouqianma/workbuddy2api-hub/pull/88)，感谢 [@baimocn](https://github.com/baimocn)）**：
  - [`wb_codearts.py`](../wb_codearts.py) `_raise_embedded(..., in_stream=True)` 在流启动后收到上游拒绝时抛出 `HTTP 429 UPSTREAM_STREAM_REJECTED`（触发退避重试 + 软冷却），首包仍保持 `400`（[`tests/_test_codearts_stream_rejection.py`](../tests/_test_codearts_stream_rejection.py)）。
- **外部启动封装 `__main__` 别名守卫（[#82](https://github.com/niyouqianma/workbuddy2api-hub/issues/82)）**：
  - [`wb_proxy.py`](../wb_proxy.py) 顶部注册 `sys.modules["wb_proxy"]` 时补充 `getattr(_main_mod, "__dict__", None) is globals()` 守卫，防止外部普通 `dict` `exec` 启动封装将 `wb_proxy` 别名错指到启动器模块。
- **全量测试**：**365 个套件：277 个 Python + 88 个 JS，365 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.4.5.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.4.5-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.4.5-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.4.4-build.1 (2026-12-07)

Dockerfile 维护
- refactor: migrate lucky, filebrowser-quantum, workbuddy2api-hub, and baihu-panel to Alpine base:21.1.1

---

### 2.4.4 (2026-12-05)

- **修复 `python -m wb_proxy` / `python wb_proxy.py` 启动下所有对话接口报 `503 no usable account` 的严重回归（[#79](https://github.com/niyouqianma/workbuddy2api-hub/issues/79)，感谢 [@xiaobai-Lethe](https://github.com/xiaobai-Lethe)、[@dw2286](https://github.com/dw2286)、[@Eswink](https://github.com/Eswink)）**：
  - [`wb_proxy.py`](../wb_proxy.py) 在 `__name__ == "__main__"` 时立即执行 `sys.modules.setdefault("wb_proxy", sys.modules[__name__])`，避免 `python -m wb_proxy`（Docker 默认入口）或 `python wb_proxy.py`（脚本/便携版启动）触发辅助模块二次导入空副本（`POOL = None`）。
  - [`wb_realm_fallback.py`](../wb_realm_fallback.py) 与 [`wb_stats_alias.py`](../wb_stats_alias.py) 新增 `_existing_proxy()` 优先识别 `sys.modules["__main__"]`，防止 `_proxy()`、`log()` 与 `_accounts_dir()` 回退到未初始化模块。
  - 新增离线回归测试 [`tests/_test_main_module_identity.py`](../tests/_test_main_module_identity.py)（真实子进程验证 `python -m wb_proxy --help` 与 `python wb_proxy.py --help` 以及无 `wb_proxy` 别名时的回落行为）。
- **全量测试**：**358 个套件：271 个 Python + 87 个 JS，358 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.4.4.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.4.4-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.4.4-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.4.3 (2026-12-05)

- **识别带引号的 TOML 表头（[PR #75](https://github.com/niyouqianma/workbuddy2api-hub/pull/75)，感谢 [@answer6141](https://github.com/answer6141)）**：
  - [`wb_agents.py`](../wb_agents.py) 放宽 `_TOML_TABLE_RE`，支持 `[projects."C:\\..."]` 等含引号/点号/反斜杠的表头，防止顶层 `model_provider` / `model` 被误插入表体（[`tests/_test_agents.py`](../tests/_test_agents.py)）。
- **CodeArts 随机 `state` 回调通过 PKCE 兑换恢复会话（[PR #76](https://github.com/niyouqianma/workbuddy2api-hub/pull/76)，感谢 [@answer6141](https://github.com/answer6141)）**：
  - [`wb_codearts.py`](../wb_codearts.py) 适配华为云随机 72 位 hex `state` 回调：当精确匹配失败且回调携带 `code` 时，由 `_exchange_any_pending()` 按时间倒序用最多 4 个 pending 会话各自的 PKCE `code_verifier` 与 DPoP 私钥尝试兑换（失败不写错误状态、保留 `secret`-only 首次回调与无标识直接拒绝，[`tests/_test_codearts_oauth_state.py`](../tests/_test_codearts_oauth_state.py)）。
- **上游模型目录补全与生成型模型过滤（[PR #77](https://github.com/niyouqianma/workbuddy2api-hub/pull/77)，感谢 [@answer6141](https://github.com/answer6141)）**：
  - [`wb_proxy.py`](../wb_proxy.py) `parse_remote_catalog()` 补全上游模型表中有但选择器列表省略的模型 id，`merge_catalog()` 放开无倍率对话模型（面板倍率为 `-`），`curate_remote_catalog()` 按 `MEDIA_TAGS` 过滤图/视频/语音模型并增补 `quick-answer` / `wb-lite` / `default-*` 非对话别名（[`tests/_test_remote_catalog.py`](../tests/_test_remote_catalog.py)）。
- **新增英文版 `README_EN.md`（[PR #78](https://github.com/niyouqianma/workbuddy2api-hub/pull/78)，感谢 [@lacioris](https://github.com/lacioris)）**：
  - 新增完整英文文档 [`README_EN.md`](../README_EN.md)，并在 [`README.md`](../README.md) 顶部加入中英语言切换链接。
- **CodeArts 行按同名模型估算价格（[PR #70](https://github.com/niyouqianma/workbuddy2api-hub/pull/70)，感谢 [@DWDN](https://github.com/DWDN)，默认关闭）**：
  - [`wb_settings.py`](../wb_settings.py) 新增 `codearts_pricing_estimate` 开关（默认 `false`），[`wb_pricing.py`](../wb_pricing.py) 的 `codearts:unpriced` 分支在开启时剥离 `-1017` / `-9999` 后缀按同名模型查策略表估价（[`tests/_test_codearts_pricing_estimate.py`](../tests/_test_codearts_pricing_estimate.py)）。
- **统计层模型别名归并（[PR #71](https://github.com/niyouqianma/workbuddy2api-hub/pull/71)，感谢 [@DWDN](https://github.com/DWDN)，默认关闭）**：
  - 新增 [`wb_stats_alias.py`](../wb_stats_alias.py) 与 `wb_settings.stats_model_aliases`（`{别名: 主 id}`，默认空表），在 [`wb_proxy.py`](../wb_proxy.py) 四个统计折叠点归并模型名称（保持 `recent_usage()` 原 id），并补充 `wb_proxy.ACCOUNTS_DIR` 默认目录回退（[`tests/_test_stats_model_aliases.py`](../tests/_test_stats_model_aliases.py)）。
- **出口间限流回退链（[PR #73](https://github.com/niyouqianma/workbuddy2api-hub/pull/73)，感谢 [@DWDN](https://github.com/DWDN)，默认关闭）**：
  - 新增 [`wb_realm_fallback.py`](../wb_realm_fallback.py) 与 `realm_fallback_chain` / `realm_fallback_key_realm` 设置接入 [`wb_proxy.py`](../wb_proxy.py) 开流路径；合入同时修正 `allow_fallback(explicit_realm)` 传参反转与 `wb_proxy.ACCOUNTS_DIR` 配置目录回退（[`tests/_test_realm_fallback_chain.py`](../tests/_test_realm_fallback_chain.py)）。
- **用量页统计范围跟随顶栏出口（[PR #74](https://github.com/niyouqianma/workbuddy2api-hub/pull/74)，感谢 [@DWDN](https://github.com/DWDN)）**：
  - [`wb_proxy.py`](../wb_proxy.py) 的 `/usage/board` 新增 `realm` 参数与按 `(区间, realm)` 分区缓存，[`dashboard.html`](../dashboard.html) 顶栏在用量页新增「全部」选项；合入同时修复 `_board_series()` / `_board_heat()` `"all"` → `None` 缓存命中键及 `_preview_usage_today()` 单出口过滤（[`tests/_test_usage_board_realm.py`](../tests/_test_usage_board_realm.py)、[`tests/_test_usage_realm_scope.js`](../tests/_test_usage_realm_scope.js)）。
- **全量测试**：**357 个套件：270 个 Python + 87 个 JS，357 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.4.3.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.4.3-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.4.3-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.4.2 (2026-12-04)

- **流式尾部 usage 帧兼容严格客户端（[PR #69](https://github.com/niyouqianma/workbuddy2api-hub/pull/69)，感谢 [@baimocn](https://github.com/baimocn)）**：
  - [`wb_proxy.py`](../wb_proxy.py) 的 `chat_usage_chunk()` 与 [`wb_codearts.py`](../wb_codearts.py) 的 `CodeArtsChatStream.__iter__()` 将流式结束前的 usage 帧由 `choices: []` 改为空 delta `choices: [{"index": 0, "delta": {}, "finish_reason": null}]`，并在流转期间丢弃上游空 `choices` 纯 usage 壳帧（保留非空错误帧），兼容 Google Antigravity 等要求每帧包含 `choices` 的严格客户端（[`tests/_test_chat_stream_usage_frame.py`](../tests/_test_chat_stream_usage_frame.py)、[`tests/_test_usage_chunk_choices.py`](../tests/_test_usage_chunk_choices.py)）。
- **支持单账号保留积分覆盖 `reserveCreditsOverride`（[#68](https://github.com/niyouqianma/workbuddy2api-hub/issues/68)，感谢 [@Yuyang-0423](https://github.com/Yuyang-0423)）**：
  - [`wb_accounts.py`](../wb_accounts.py) 为账号新增可选字段 `reserveCreditsOverride`（`null`/留空 = 继承全局/分版本 `limits.reserve_credits`；`0` = 不保留、允许耗尽至 0；正整数 = 自定义留底值），`AccountPool.apply_reserve_credits()` 优先采用单账号覆盖，`to_dict()`、`public()`、`normalise_import_row()` 及重登保值逻辑均完整保留该字段；新增 `AccountPool.set_reserve_credits_override()` 落盘并立即重算生效。
  - [`wb_proxy.py`](../wb_proxy.py) 的 `/accounts/set` 支持 `reserveCreditsOverride` 参数校验与修改，并同步更新 `nothing to update` 400 提示。
  - [`dashboard.html`](../dashboard.html) 账号表格在「权重」旁新增「保留积分」输入列（桌面 `colgroup` / 宽屏比例、移动端卡片布局、分组行与续行 `colspan="12"`、表头排序 `SORT_COL_KINDS.accounts` 与三语词典同步更新），新增 [`tests/_test_account_reserve_override.py`](../tests/_test_account_reserve_override.py) 与 [`tests/_test_account_reserve_override_ui.js`](../tests/_test_account_reserve_override_ui.js)。
- **全量测试**：**352 个套件：266 个 Python + 86 个 JS，352 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.4.2.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.4.2-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.4.2-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.4.0 (2026-12-03)

- **新增 CodeArts 账号积分明细弹窗（[PR #66](https://github.com/niyouqianma/workbuddy2api-hub/pull/66)，感谢 [@Charlesmingquan](https://github.com/Charlesmingquan)）**：
  - [`wb_codearts.py`](../wb_codearts.py) 与 [`wb_proxy.py`](../wb_proxy.py) 新增只读端点 `POST /codearts/accounts/credits`，聚合并展示 `snap-manager/v1/statistics/plugin`（套餐名、状态、有效期 `start_date`/`end_date`、规格与四类积分构成：合计/基础套餐/按需/赠送）与 `/v1/ops/delivery?channel=IDE`（活动积分及到期时间），附 [`tests/_test_codearts_credit_detail.py`](../tests/_test_codearts_credit_detail.py)。
  - [`dashboard.html`](../dashboard.html) 「CodeArts 账号」新增「明细积分」按钮与弹窗（按 `seq` 序号丢弃快速切换导致的过期响应），并在后端统一校验空 `uid` 返回 HTTP 400。
- **修复 CodeArts 请求列表记录真实推理强度（[PR #65](https://github.com/niyouqianma/workbuddy2api-hub/pull/65)，感谢 [@Charlesmingquan](https://github.com/Charlesmingquan)）**：
  - [`wb_proxy.py`](../wb_proxy.py) `_open_codearts_chat()` 改为返回 4 元组 `(stream, account, model, effort)`，取 `wb_codearts.build_chat_body()` 归一化后的 `reasoning_effort`；统一 `/v1/chat/completions`、`/v1/responses` 与 Anthropic `/v1/messages` 三条 CodeArts 分支透传真实 `effort`，修复此前 `/v1/responses` 与 `/v1/messages` 将 `model` 误当成 `effort`、`/v1/chat/completions` 未传 `effort` 的问题；新增 [`tests/_test_codearts_reasoning_effort.py`](../tests/_test_codearts_reasoning_effort.py)。
- **全量测试**：**348 个套件：263 个 Python + 85 个 JS，348 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.4.0.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.4.0-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.4.0-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.3.9 (2026-12-02)

- **修复面板修改密码触发 401 踢出登录的竞态与错误提示吞没问题**：
  - [`wb_settings.py`](../wb_settings.py) 的 `PanelSessions` 新增 `revoke_others(keep_token)`，[`wb_proxy.py`](../wb_proxy.py) 的 `POST /panel/password` 改密为非默认密码时只吊销其他浏览器会话、保留当前标签页会话，消除 5 秒定时轮询带着旧 token 在飞晚到触发 401 踢下线的竞态（此前仅改成 `admin` 时未吊销旧 token 才不触发）。
  - [`dashboard.html`](../dashboard.html) 的 `postJSON()` 新增 `keepSessionOn401` 选项，`savePanelPassword()` 与 `saveIdentityVersions()` 遇到「当前密码不正确」等业务校验 401 时留在当前页弹出明确错误提示，不再被通用 401 拦截器清会话踢出；`getJSON()` 与 `postJSON()` 同时校验 `sentToken === PANEL_TOKEN`，避免过期旧 token 的延迟响应误杀新会话。
- **修复纯文本入口编辑 API Key 误退出登录**：`loadKeyExtraModelCatalog()` 改用普通 `fetch`，`/v1/media/models` 在纯文本号池入口返回 `403 pool_boundary` 时静默降级，不再触发 `panelSessionLost()`。
- **回归测试**：扩展 [`tests/_test_panel_password.py`](../tests/_test_panel_password.py) 并新增 [`tests/_test_panel_password_ui.js`](../tests/_test_panel_password_ui.js)；全量测试 **341 个套件：256 个 Python + 85 个 JS，341 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.3.9.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.3.9-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.3.9-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.3.7 (2026-12-01)

- **实时 `/v3/config` 成为模型倍率唯一真相**：
  - [`wb_proxy.py`](../wb_proxy.py) 的 `merge_catalog()` 新增 `source` 参数并在 `fetch_models()` 与 `refresh_catalog()` 中透传；当目录来自实时上游 API（`source == "remote"`）时，直接采信上游返回的实时 `credits`（例如国际版限免期间 `deepseek-v4.1-flash` 自动显示 `x0.00`，活动结束后上游改回 `x0.11` 也会自动同步，无需修改静态表再次发版）。
  - 保留本地桌面旧缓存 / 兜底路径（`source != "remote"`）的 `#774` 防降级保护，离线或旧缓存仍维持静态表中的已付费价格兜底。
  - 更新 [`tests/_test_remote_catalog.py`](../tests/_test_remote_catalog.py) 覆盖实时限免同步、活动恢复及本地缓存 `#774` 防降级场景。
- **全量测试**：**338 个套件：255 个 Python + 83 个 JS，338 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.3.7.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.3.7-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.3.7-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.3.4 (2026-11-30)

- **用量与请求列表加载提速**：
  - [`wb_pricing.py`](../wb_pricing.py) 的 `runtime_overrides()`、`markup_for()` 改走已有 1s TTL `_file_key(path)` 缓存并纳入 `_data_paths()`，`save_runtime_override()` 写入后即时失效，消除用量全量折叠期间每行一次 `nt.stat` 与路径拼接开销（真实 5 万条数据冷扫描从 ~10.9s 降至 ~2.5s）。
  - [`wb_proxy.py`](../wb_proxy.py) 的 `Handler._send_json_bytes()` 对 ≥ 2 KB 且客户端支持 `Accept-Encoding: gzip` 的面板 JSON 响应自动做 deterministic gzip 压缩（附 `Vary: Accept-Encoding` 与 `-gzip` ETag 304 协商），`_json_cached()` / `_json_cached_panel()` 复用 `(etag, redacted)` 字节缓存。
  - 强化 `/usage/recent` `_recent_cached_entry()` 指纹缓存（移除日志未变时的 15s 硬过期、扩大至 32 槽并复用给非 `watch=1` 与 `watch=1` 请求）。
  - [`dashboard.html`](../dashboard.html) 的 `startDashboard()` 并行发起 `loadSettings()` 与 `initRealm()`，`loadAnalytics()` 并行发起趋势/剩余用量/积分获取请求；服务启动后通过守护线程 `_start_usage_warmup()`（可通过 `WB_USAGE_WARMUP=0` 关闭）后台静默预热统计与常用请求列表缓存。
- **控制台可观测性与运维增强**：
  - 首页 `Handler._dashboard()` 在命中 `_dashboard_gzip_cached(etag)` 时直接返回缓存压缩字节，跳过多余磁盘读取。
  - 设置页展示 `11-128` 抢救记忆统计并提供「清空抢救记忆」按钮（`POST /settings/rescue/reset`）；请求列表、搜索筛选与失败详情弹窗新增 `降级自 <原模型>`（`fallback_from`）徽章；「模型 6004 逐级降级链」增加可视化下拉快捷填表；账号列表筛选新增 `不可续期 / 凭证失效`（`non_renewable`）。
- **NAS Docker 部署指南**：新增 [`docs/NAS-DOCKER.md`](NAS-DOCKER.md) 并在 `README.md` 与 `release/portable.txt` 收录。
- **全量测试**：**335 个套件：253 个 Python + 82 个 JS，335 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.3.4.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.3.4-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.3.4-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.3.2 (2026-11-29)

- **CodeArts 细粒度可用性与登录/缓存优化（PR #50 / #51 / #52 / #53）**：按「账号 × 模型」追踪可用性，单模型异常不再连坐整号；冷却时长与错误阈值改为可配置，连接层错误不再冷却账号、流内首包异常归入 `CodeArtsUnavailable`；修复浏览器 OAuth 登录链路问题；仅在目录相关开关变化时才清理模型缓存。
- **日志查询性能优化（PR #49）**：新增反向读取文件的高效迭代器，优化大日志查询性能。
- **账号表 11 列重构与全站控制台 UI 打磨**：账号表精简为 11 列（`勾选 / 档位 / 账号 / 标签 / 状态 / 活动 / 出口 / 权重 / 积分 / 用量 / 操作`），收窄`账号`列并统一全列居中对齐；桌面行内移除重复版本、`oauth` 与`设备码`（完整账号 ID、来源与设备码收进昵称悬停提示），`标签`列改为常驻显示的 2×2 等高胶囊网格；修复左侧固定列缝隙与停用徽章文案；同步统一模型页版本切换器，并优化总览、用量、自动化任务、媒体、智能体、设置、日志与接入页多处细节。
- **移动端（手机视口）适配修复**：修复窄屏搜索框因 `flex-basis: 220px` 被纵向撑高、左上角菜单图标被按钮内边距压扁、手机端双层嵌套滚动条、账号卡片标签/下拉高度不齐，以及`当前禁用`卡片缺少字段标签的问题。
- **全量测试**：**327 个套件：247 个 Python + 80 个 JS，327 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.3.2.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.3.2-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.3.2-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.3.1 (2026-11-29)

- **总览出口卡片布局修复**：恢复 `v2.2.3` 的宽屏横排布局。`v2.3.0` 的 Tailwind 样式收口删掉了 `.realm-cards-grid` 的 `display:grid`，只留下间距，导致国际版、国内版和「网关默认出口」三张卡片纵向堆叠；现在宽屏重新三列横排，中屏两列、窄屏单列，并保留默认出口卡片与一键切换按钮。
- 新增 `tests/_test_overview_realm_cards_layout.js`，锁定容器网格、响应式列数与切换按钮，避免后续样式整理再次误删布局。
- 全量测试：**326 个套件：246 个 Python + 80 个 JS，326 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.3.1.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.3.1-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.3.1-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.2.9 (2026-11-28)

- **媒体页结构修复**：修复 `pageMedia` 提前闭合导致「图片去水印」「文本嵌入」「MCP 服务」三块落入「用量」页的问题；三块重新只属于媒体页，并新增容器闭合回归测试。
- 全量测试：**324 个套件：245 个 Python + 79 个 JS，324 passed, 0 failed, 0 skipped**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.2.9.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.2.9-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.2.9-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.2.7 (2026-11-27)

- **全量备份与恢复**：在「设置 → 系统与维护」下载 ZIP，包含账号、网关设置、API Key、完整用量流水及历史归档、订阅桥数据。导入会校验 ZIP，确认后在下次重启时恢复。恢复前的数据会保留，中断或写入失败可回退。
- **按模型估算积分消耗**：用量明细显示每百万 Token 的积分消耗、每积分对应的 Token 和扣分样本数。按所选区间内同时记录实际扣分与 Token 的成功对话计算，继续使用增量用量聚合。
- **账号表列宽**：桌面账号列收窄为 184px，余量分给出口和积分列。
- **网页签到测试**：固定重试测试使用的模型候选，避免模型目录缓存的变化造成 CI 误报。

- **Claude 桌面版直连（PR #37）**：新增默认关闭的 `claude-*` 模型名前缀映射（`claude-opus*` → `deepseek-v4-pro`，`claude-sonnet*` / `claude-haiku*` → `deepseek-v4.1-flash`），覆盖 `/v1/messages`、`/v1/messages/count_tokens`、`/v1/responses`、`/v1/chat/completions` 四条入口；回显真实模型 ID，未知模型仍返回 400，API Key 白名单同时认客户端名与解析后的名。映射表可用 `CLAUDE_ALIAS_OPUS/SONNET/HAIKU`、`WB_CLAUDE_ALIASES` 或设置里的 `claude_aliases` 覆盖，`off` 关闭。
- **推理强度归一化（默认关闭）**：客户端发来的 `xhigh` / `ultra` 归一化为上游的 `max`（Responses 的 `reasoning.effort` 与 Chat 的 `reasoning_effort` / `reasoningEffort` 都覆盖；模型自己声明该档位时保持原样，避免 `deepseek-v4-pro` 的 `xhigh` 被降级），Anthropic `thinking.budget_tokens` 的档位换算写在文档里；日志新增 `effort_from` / `effort_to`。表可用 `WB_EFFORT_ALIASES` 或设置里的 `effort_aliases` 覆盖，`off` 关闭。
- 新增 `tests/_test_claude_model_alias.py`、`tests/_test_effort_alias.py` 与一键验收脚本 `scripts/acceptance_claude_effort.py`（假上游 + 真实网关链路，18 项断言）。文档见 [CLAUDE-DIRECT-AND-EFFORT.md](CLAUDE-DIRECT-AND-EFFORT.md)。
- **API Key 累计积分额度（PR #39）**：在 Key 编辑区设置总额度或按剩余额度填，默认不限。统计增量读取归档和当前用量日志，已入账积分达到上限后，新对话、音频及图像 / 视频请求返回 403。已在途的请求可能超额，统计异常时放行。可用 `WB_KEY_CREDIT_TOTALS=0` 关闭统计。
- 全量测试：**319 个套件：241 个 Python + 78 个 JS**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.2.7.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.2.7-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.2.7-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.2.4 (2026-11-26)

- **全新控制台壳层与 10 页面重构**：侧栏收拢为 3 组（核心运行 / 能力与任务 / 系统），顶栏升级可交互版本切换器，移除页内重复标题与冗余锚点条；设置页重分为 6 组二级导航并支持全分组检索；账号、用量、媒体、接口、智能体、自动化任务与日志同步优化操作层级与移动端响应式适配。
- **统一模型（出口感知）设置面板（PR #33）**：设置「模型与路由」新增可视化开关与出口映射表（对外名 / `wb_cn` / `wb_intl` / CodeArts），服务端 `/settings` 与 `/settings/save` 同步支持 `unified_models` 与 `unified_models_enabled`；默认关闭，空表不误写入示例映射。
- **429 积分耗尽余额保护与凭证误判修复（PR #34）**：收紧 `_auth_failure_text` 避免非 401 响应体（如 `code 14018` 或含 `401` 的 `requestId`）误报凭证失效，同时保留非 401 显式 `invalid_token` / `token expired` 识别；新增 HTTP 429 / `code 14018` 余额保护（保护至次日 04:00）与面板「额度耗尽」徽章。
- **CodeArts 认证自愈与即将过期积分（PR #35 / #36）**：CodeArts 401/403 改为强制刷新 + 原地重试 + 指数退避，仅 `refresh_token` 被上游明确拒绝时置独立状态 `needs_relogin`（「需重新登录」），不再永久停用账号，并修正并发刷新去重与重试后非认证错误分类；总览与账号列表新增显示即将过期积分。
- **面板「默认出口」下拉直选（PR #31）**：默认出口切换改为下拉直选并即时保存，修正 Next UI 下拉定位。
- **国内版福利随机排程（PR #32）**：默认关闭，保留原 09:00 / 21:00 排程。开启后，未配置自定义时段的国内版签到和猫猫旅行在北京时间 08:00–10:00 抽取时段，21:00 仅补领待领取旅行奖励。支持锁占用补跑、重启恢复和逐任务覆盖。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.2.4.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.2.4-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.2.4-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.2.3 (2026-11-24)

- **Responses 工具历史修复（Issue #26）**：并行工具批次中夹入孤立结果或开发者提示时，网关继续扫描并重排同批次结果；同一 `call_id` 的重复结果只保留第一条，避免上游 `400 / code 11148` 退役会话。
- **TraeCode 指纹消毒（PR #30）**：仅将 system / developer / assistant 中的 `You are an interactive agent in TraeCode` 改写为 `You are an interactive agent`，规避上游非官方渠道拦截，用户与工具内容不变。
- **出口感知统一模型名（PR #28 / #29）**：新增默认关闭的 `unified_models` 数据层；开启后 `/v1/models` 仅在目标模型属于当前出口时宣告统一名，并在 chat、Responses、Anthropic Messages 三类入口按出口解析真实模型 ID。Key 白名单同时接受客户端原名。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.2.3.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.2.3-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.2.3-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.2.2 (2026-11-23)

- **CodeArts 余额汇总接口**：新增 `GET /v1/balance-summary`，支持 `Authorization: Bearer` 与 `?key=`，仅合计该 Key 允许使用的启用账号缓存积分（快照缺失返回 `null`，不主动打上游刷新）。
- **国内版出站身份与面板默认值**：国内版桌面与内置 CLI 默认版本同步至 `WorkBuddy 5.11.3 / CLI 2.176.0`，设置页分别显示国内与国际内置 CLI 默认值；已有用户覆盖保持不变。
- **计费头宽松清洗增强**：开启 `WB_SANITIZE_LOOSE_BILLING=1` 时，首行超过 400 字符但以 `x-anthropic-billing-(?:header|hdr):` 开头时，只剥离行首计费头与紧随的 `cc_*/cch=` 键值对，保留同行子代理提示词正文；默认严格模式维持不变。
- **控制台交互与密码框修复**：登录与修改密码确认框在隐藏时保持 `disabled` 且离开设置页自动关闭并清空；导航与页面将「自动化」更名为「自动化任务」、签到与活跃记录迁入「自动化任务」、号池工具默认折叠、账号/模型表格表头吸顶、模型清单支持保存勾选与 Pro Only 账号自适应默认勾选、每日任务拍平展示，并修复 `MODELS_DATA` 隔离读取。
- **语音接口**：TTS 缺少结束帧时按截断处理。ASR 支持 `response_format=json/text`，其他格式返回 400。
- **Responses 回放**：合并同轮说明、可见思考和工具调用，尊重最终回复及压缩边界。跳过托管工具回执和不可解的压缩密文，并限制转发摘要的大小。
- **上游错误**：流内 `11102` 按请求错误处理，非流式接口返回 400，流式接口发送对应协议的终止错误。
- **工具 Schema 与错误分类**：保留正则约束并转换 Go 校验器不识别的 Unicode 转义。`11103`、`11152` 按请求错误处理，网页抓取的 `15021`、`15022` 分别报告目标站策略拒绝和连接失败。
- **网页工具统计**：搜索、抓取和组合接口记入请求台账，带请求 ID、Key 标识、状态和耗时，积分记为 0。
- **便携更新**：下载完整后才原子替换更新包，下载中断自动清理临时文件。
- **启动预热刷新全部账号**（PR #21）：余额刷新器首次 tick 改为 `warm_sweep()`，逐个（默认间隔 2 秒）异步刷新全部可用账号并跳过禁用/冷却账号，停止等待可中断；`WB_CREDITS_WARM_START=0` 关闭预热并保留原首轮单账号刷新行为。
- **免费模型低余额保留线豁免**（PR #20）：在保留账号层 `free_models` fail-closed 边界的前提下，`free_models_by_realm()` 按 `CONFIRMED_FREE_MODEL_IDS`（`hy4flash-free` / `hy4free`）→ 内置快照 → 桌面缓存 → 活目录优先级叠加并支持更高层显式非零价格覆盖移除免费豁免，账号层大小写无关匹配 `self.free_models`。
- **归档日志缓存修复**：修复 Windows NTFS 同刻时间片下 `wb_usage_io.rotate()` 新增段后未失效归档目录缓存导致的冷重建段遗漏。
- 全量测试：**313 个套件：235 个 Python + 78 个 JS**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.2.2.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.2.2-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.2.2-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.2.1 (2026-11-21)

- **修复 Docker 镜像缺少 `wb_webgateway/`**：Dockerfile 只复制了 `wb_*.py`，网页工具网关在容器里会因 `No module named 'wb_webgateway'` 静默降级，`/health` 仍返回 200。镜像现在显式复制整个子包，并新增 Dockerfile 回归断言。
- **修复便携包与 OpenWrt 包缺少 `wb_webgateway/`**：`release/portable.txt` 原先只登记 `wb_*.py`，`.ipk/.apk` 构建也只收集 `wb_*.py`。便携包清单、OpenWrt 安装规则和两种打包脚本现在都包含完整的 `wb_webgateway` 子包，并新增覆盖嵌套模块的发布资产测试。
- **便携包自动更新改用新仓库**：`wb_update_portable.REPO_DEFAULT` 仍指向已停用的旧仓库，面板下载更新包会 404；现已切换到 `niyouqianma/workbuddy2api-hub`，并新增默认仓库断言。
- 全量测试：**312 个套件：234 个 Python + 78 个 JS**。GitHub CI 通过 Ubuntu 3.9 / 3.12、Windows 3.12 完整矩阵后发布。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.2.1.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.2.1-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.2.1-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.2.0 (2026-11-20)

- **OpenAI 兼容语音接口**：新增 `POST /v1/audio/speech` 与 `POST /v1/audio/transcriptions`。TTS 支持 WAV / PCM（上游不提供 MP3，请求 MP3 会明确返回 400），ASR 支持 multipart `file` / `audio` 字段与 3 MB 上限；`15052` 返回 413，`15053` 返回 400。
- **音频能力开关**：媒体页新增「语音合成 TTS」「语音转写 ASR」，两者默认关闭；开启后使用文本号池账号，遵守 API Key 白名单、指定账号和号池边界。
- **音频记账**：TTS / ASR 成功与失败行分别记录 `kind=tts/asr`、`cost_policy=audio`，运行日志也按对应 tag 归类。
- **流内错误按失败终态处理**：Chat 流在已输出正文后收到上游 error 时，只发送错误帧，不再补正常 finish / usage / `[DONE]`；Responses 发送 `response.failed`；Anthropic Messages 发送原生 error 事件并记录失败。
- **设备 token 请求头安全处理**：含 Unicode、换行或非法字符的设备 token 会被忽略，避免 `UnicodeEncodeError` 或请求头注入导致整个账号不可用。
- **运营任务补全**：补齐星巴克协作、记者节福利、真实技能分享渠道、模板四事件组；技能分享必须拿到 `channel_id`、`share_code` 与链接，进度确认后才领奖。任务页将「本期 Buddy 加油站活动」改名为「Buddy 加油站签到」。
- **文档精简**：README 的版本更新段只保留 `docs/CHANGELOG.md` 入口。
- 全量测试：**312 个套件：234 个 Python + 78 个 JS，`312 passed, 0 failed, 0 skipped`**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.2.0.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.2.0-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.2.0-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.1.3-build.2 (2026-11-18)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.1.3-build.1 (2026-11-18)

Dockerfile 维护
- feat(ci,addons): unify OCI/GHCR metadata & Action Summary, update workbuddy2api-hub repo & a2api patch [skip-rebuild]
- refactor(patches): centralize apply-patches.sh via build-contexts and auto-map /src/<repo> [skip-rebuild]
- feat: unify build-time hot-patching architecture and dockerfile partitioning
- feat(healthcheck,skills): 全量标准化 Healthcheck 规约体系与智能体部署时序推导引擎
- feat(s6): standardize S6-rc v3 architecture, decouple alist-tvbox services, and eliminate startup race conditions
- fix(addons): resolve upstream runtime parameter discrepancies and configuration faults
- refactor(addons): complete repository-wide config streamlining, zero-option TZ, and entrypoint timezone fallback
- refactor(addons): eliminate synthetic credentials and enforce zero-default service startup
- refactor(addons): streamline runtime configuration, adopt zero-option TZ, and migrate to supervisor socket

---

### 2.1.3 (2026-11-13)

- **CodeArts 并发占满改为有界排队**（#886 / #887）：单账号并发槽被占满时最多等待 `busy_wait_seconds`（默认 10 秒，范围 0–120），名额释放通过 `Condition` 立即唤醒；超时返回可重试的 429 `rate_limit_error` 并带 `reset_at`，不再误报 502「没有可用的账号」。真正空池 / 全停用 / 全冷却仍提示添加账号；多账号仍优先选空闲账号。
- **工具 Schema 关键字类型纠偏**（#885）：数字、布尔、字符串约束字段统一纠偏，`enum` / `examples` 形状校验，并拒绝 `NaN / Infinity`，修复上游 code 11129。
- **清理合并遗留的重复顶层定义**（#888）：删除 `wb_proxy.py` 中不生效的旧 `credits_remain_of` 与 per-key 并发实现，避免后续维护误改。
- **运营活动任务自动化**：新增星巴克协作与记者节福利活动，接入 `/portal/activity/tasks` 的任务读取、`viewed`、事件上报、`claim` 与 `claimed_at` 回读确认。星巴克自动完成 3 次小程序对话和专家对话；记者节自动完成指定专家、`interview-material-organizer` 技能体验及桌面 `playbook_prompt_send` 灵感任务。手机端 App 对话任务只提示、不伪造，完成后再运行会自动补领。
- **活动与成长任务解耦**：运营活动走独立的 portal 契约，不再依赖成长任务清单是否下发；成长任务暂时为空或读取失败时，一次性 / 活动入口仍会继续执行活动任务并分别记录原因。
- **真实技能分享**：`skill_share` 先从市场技能目录取可分享技能，调用 Open Platform `asset-shares/c2c/channels` 创建真实分享渠道；只有同时拿到 `share_code` 与 `link` 才上报 `skill_share_channel_action` 的 `click` / `success` 事件，服务端进度确认后才领奖。渠道创建失败、缺少链接或事件上报失败均不伪造、不领奖。
- **模板任务真实场景**：`template_5` 从 `/console/as/support/scenes` 读取真实场景 ID，按缺口逐组上报 `agent_task_created`、`agent_task_created_with_template`、`template_used`、`playbook_prompt_send` 四事件；服务端不可用时才回落到内置场景表，进度未确认不提前领奖。
- **测试**：新增活动任务读取、viewed、进度补发、专家 / 技能 / 桌面事件、App 边界、领奖回读，以及技能分享渠道 / 链接校验和模板真实场景 / 四事件组 / 进度确认测试。
- 全量测试：**306 个套件：229 个 Python + 77 个 JS，`306 passed, 0 failed, 0 skipped`**。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.1.3.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.1.3-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.1.3-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.1.2 (2026-11-12)

- **请求列表支持失败详情与筛选**（#883）：最近请求现在可按账号、模型、API Key 和结果筛选；失败状态可直接展开完整错误，不再只能看到截断的一行。筛选与分页在后端完成，跨区域扫描有上限，不会为了筛一页把全部日志读进内存。
- **CodeArts 请求积分不再恒为 0**（#866）：CodeArts 聊天 SSE 只返回 token，不返回逐请求 `credit`。网关现在在请求发出前读取账号累计已用积分，响应结束后按差值写入本次 usage 行；`chat/completions`、`responses`、`messages` 的流式与非流式共用同一结算点。采样失败、计数回退或上游已返回非零 `credit` 时不改写，且查询失败不会影响正常聊天。
- **计费头的宽松兜底**（`WB_SANITIZE_LOOSE_BILLING`，默认 `0` = 关闭）：#853 / #854 把清洗作用域收紧成「整块都是 `cc_*` / `cch` 元数据」的形态，误删最少；但客户端一旦改字段名或多塞一个未知键，`_billing_payload_is_metadata()` 就判它「不是元数据」，整行原样留下——而这类行每个请求都不同，留在 system 首部等于每轮把整段前缀的 prompt 缓存打掉，命中率静默归零、没有任何报错可循。开关打开后，严格解析认不出但首行看着就是计费头（≥2 个 `cc_*=` / `cch=` 键值，且≤400 字符）时整段删除；续行只在自身也是合法元数据行时才被带走。默认关闭，行为与现在逐字节一致。
- **Key 级日 token 限量**（`daily_token_limit`，单位 M，`0` = 不限）：新增按 Key 折叠的用量视图 `keytokens`（与账号维度的 `tokens` 是同一批行的两种折叠，不增加 I/O）。**先按 key 累加再判 uid 为空**：400 之类的失败行没有 `account` 字段，先在 uid 上跳过就会漏掉它们。超限时在**并发槽位之前**返回 `403 permission_error`（已超额的 Key 不该先排队等 `WB_CHAT_SLOT_WAIT` 秒再被拒），`/v1/messages` 走 Anthropic 错误信封。面板：编辑弹窗新增「日 token 限量 (M)」输入框与「日限 NM」徽标；`/settings/save` 在请求体缺该字段时沿用已存值，老面板保存不会把日限量清成 0。
- **Key 级并发上限改为有界排队**：`concurrency_limit` 占满时不再立刻返回 429，而是最多等待 `WB_CHAT_SLOT_WAIT` 秒（默认 30，与全局对话槽位同一预算）再判定；多进程客户端在工具调用密集时的瞬时超并发不再表现为「网关抽风」。信号量按 Key 懒创建，`limit` 变化时按当前占用重建，`limit <= 0`（不限）不建信号量；归还路径对多还、限流调小都做了幂等保护。
- **面板回显 `concurrency_limit`**：该字段上游只存不显，面板读不到就显示 0，用户再保存一次会把真实值写回 0。
- **单发 `/v1/messages` 的稳定亲和键**（`WB_MSGSTAT_SHARDS`，默认 `0` = 关闭）：Claude Code 等客户端的一次性调用是 `[system, user]`，user 文本每次不同；`affinity_route()` 用 `msgs[:2]` 派生会话键，于是每次调用都被当成新会话、被轮询派到不同账号。上游 prompt 缓存**按账号存放**，换号等于整段前缀重付。打开开关后，同一 *(API Key, 模型, system, tools)* 组合的调用按用户文本哈希分到 ≤N 个固定账号并持续复用，稳定前缀继续命中；流式主循环与已续轮请求仍走原有的前缀亲和，行为不变。
- **第 2 轮继承第 1 轮绑定**：`affinity_stable_key_enabled` 打开时第 1 轮哈希 `msgs[:2]`、第 2 轮哈希 `msgs[:3]`，中间必然换一次冷号。现在第 2 轮会把新键 prebind 到第 1 轮用过的账号（仅在客户端未自带会话键、且键确实变化时生效）。
- 两处改动都只作用于 `/v1/messages`；`/v1/chat/completions`、`/v1/responses`、`/v1/completions` 的派单路径一行未改。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.1.2.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.1.2-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.1.2-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

### 2.1.1-build.1 (2026-11-12)

rootfs 维护
- docs: unify README layout and align real configs across all addons
- refactor(hubs): enforce unset-by-default env policy and document presets

---

### 2.1.1 (2026-11-12)

- **每日活跃自动模型回退**：国际版每日活跃在「自动化 → 国际版每日签到」新增「优先 DeepSeek Flash，失败切免费模型」开关，默认开启并即时保存。自动模式先试 `deepseek-v4.1-flash`，额度 / 限流 / 模型不可用时按当前渠道实时目录顺序切换免费模型；关闭后直接从免费模型开始。手工指定的候选序列仍严格按面板顺序执行。
- **桌面腿与网页腿共用候选序列**：桌面身份轻量对话此前失败不会换模型，网页建会话遇到 `14018` 也不会回退；现在两条链路都按同一候选序列切换，`11140` 账号封禁与 `401` 凭证失效仍立即停止，不会误换模型放大风控。
- **免费模型目录补全**：自动候选会合并实时 `/v3/config` 缓存、桌面缓存、网关最近一次成功目录存档与内置快照，并排除当前已按付费倍率计价的 `deepseek-v4.1-flash-sg`。
- **DSH 视觉模型声明保留**（#858）：修复 `yaml_refs_upsert()` 无法处理 DSH flow-map `refs` 的问题；只有目录标记支持视觉的模型才写入 `input: [text, image]`，纯文本模型不再被误标为视觉模型。

<!-- release-download-block -->
#### 下载说明

- `workbuddy2api-hub-v2.1.1.zip`
  - 通用便携版（Python 源码 + 看板 + 启动脚本）
  - Windows / macOS / Linux
  - 需要 Python 3.9+
  - 内置 Windows amd64、macOS 与 Linux amd64 / arm64 的 Go/uTLS bridge
  - 未设置 TLS 模式时默认 auto；桥不可用时自动回退 Python，无需安装 Go
  - 解压后使用对应平台的启动脚本

- `workbuddy2api_2.1.1-1_all.ipk`
  - OpenWrt 的 opkg 系安装包
  - 适用于对应受支持的旧版 OpenWrt 路线

- `workbuddy2api-2.1.1-r1.apk`
  - OpenWrt 25.x+ 的 apk-tools 安装包

- `SHA256SUMS`
  - Release 资产的 SHA-256 校验值

---

<!-- auto-generated by CI -->
