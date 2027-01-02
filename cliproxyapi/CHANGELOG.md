### 8.2.1 (2027-01-02)

#### Changelog

- fix(home): speed up failover across Home nodes (7ec8d779d)
- fix(claude): preserve headerless continuity across translated replies and retries (c6fec0f7e)
- fix(home): preserve dispatch outcomes and recovery targets during failover (54e3e3054)
- feat(home): debounce failover and wait up to 300ms for dispatch recovery (b1ce3a7e1)
- fix(home): keep requests available during rebalance and retry startup (30878bab0)
- fix(home): treat winsock errors as transient (076d9ddb6)
- feat(home): release membership on graceful CPA shutdown (d25f445c7)
- fix(claude): clone continuity predecessor IDs to avoid retaining request buffers (e058788c5)
- fix(copilot): preserve reserved collaboration tools on native responses routes (fb9bdfd7a)
- fix(home): keep verified subscriptions during rebalance registration contention (aaf049b27)
- Merge pull request #9467 from router-for-me/cluster (42fa46736)


#### What's Changed
* feat(home): speed up failover and debounce dispatch recovery by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9467

#### PANEL_VERSION (cpamp-hq/cpamp v2.0.5)
#### CPAMP v2.0.5

> **语言**：[English ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.5/docs/release-notes/v2.0.5-en.md) · [日本語 ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.5/docs/release-notes/v2.0.5-ja.md)
> **反馈与交流**：[GitHub Issues](https://github.com/cpamp-hq/cpamp/issues) · [Telegram 群](https://t.me/cpa_mp) · [QQ 群](https://qm.qq.com/q/p75iBd47Xc)

<!-- cpamp-update
{
  "summary": {
    "zh": "修复 Codex 生图限流误停整个凭据的问题，完善通用插件配额一致性、前后端费用口径统一和插件安装结果核对，并显著降低 v2 服务端内存占用。",
    "en": "Stops Codex image-generation rate limits from disabling whole credentials, hardens generic plugin quota state, unifies frontend/backend pricing coverage and plugin install verification, and lowers v2 server memory usage.",
    "ja": "Codex の画像生成レート制限で認証情報全体が無効化される問題を修正し、汎用プラグインのクォータ整合性・費用計算の一貫性・プラグイン導入結果の照合を改善するとともに、v2 サーバーのメモリ使用量を削減しました。"
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": "v2.0.0-beta.1",
    "upgrade_guide_url": "https://cpamp-docs.seakee.dev/operations/update.html"
  },
  "compatibility": {
    "minimum_cpa_version": "v8.1.29"
  }
}
-->

#### 本次版本重点

- **Codex 生图限流不再误停整个凭据**：当 Codex 凭据仅触发图像生成配额限流（429）时，不再自动禁用该凭据，也不会延长已有的文本配额冷却时间，同凭据的文本请求可继续正常使用。
- **通用插件配额更稳定、隔离更干净**：通用插件刷新仅返回套餐信息、部分数据或临时失败时，会保留已有配额窗口与原始观测时间；异常越界比例会被直接忽略，不再误显示为 `0%` 或 `100%`；切换插件绑定、配额来源或插件实例后自动清理旧来源残留配额。
- **前后端费用口径统一与不完整计价清晰标注**：仪表盘、实时监控、用量分析、年度回顾和账号配额窗口统一采用一致的计价规则，清晰区分明确配置的 `$0.00`、部分计价 `≈$X.XX` 与暂不可用 `—`；模型定价页将明确设置的 `$0.0000/1M` 与未配置 `--` 区分展示并拦截负数基础单价。
- **缺价不再隐藏配额窗口用量**：账号精简列表与详情抽屉在缺少或仅有部分费用数据时，仍正常展示真实 Token 用量与 Token / 请求预估。
- **插件安装与干净重装核对更可靠**：已安装插件与插件商店页会按确认目标核对安装和删除回执，并将本次操作结果与当前运行中的插件状态分开显示，避免异步重载期间误报成功或混淆“待重启”与“被拒绝”。
- **显著降低 v2 服务端内存占用**：优化管理服务按需加载离线面板、流式输出静态资源与启动扫描开销，并精简启动器依赖，降低常驻内存与启动分配峰值。

#### 升级摘要

- 本版无数据库结构变更或破坏性改动，Full 版仍内置 CPA `v8.1.29`。
- 若个别历史时段混合了已完整计价与缺少单价的请求，对应统计会明确标注为部分计价（`≈$X.XX`）或暂不可用（`—`），请求数与 Token 数保持完整；可在「模型定价」中补齐对应模型单价。
- **从 v2.0.0–v2.0.4 或 v2 Beta / RC 升级**：`stable`、`rc` 与 `beta` 更新通道均会收到本版。Linux / Docker 可直接在「系统更新」安装签名更新，或切换至 `seakee/cpamp:latest`（Slim）/ `seakee/cpamp:full`（Full）或精确标签 `2.0.5` / `2.0.5-full`。Linux 用户级（`linux-user-external`）以及 macOS / Windows 原生部署请停机后使用对应架构原生包离线替换升级。
- **从 1.x 迁移**：请先将源 CPA 升级至 `v8.0.55+`（推荐 `v8.1.29+`），并使用受控迁移脚本执行；数据规模达到 512 MiB 以上时建议按提示评估 `--history-mode deferred` 缩短停机窗口。**切勿直接用 v2 挂载覆盖原 1.x `/data` 卷**。[升级与回退指南](https://cpamp-docs.seakee.dev/operations/update.html)
- 升级前请停止写入，完整备份数据目录、SQLite、`data.key`、配置和认证文件。回退前请运行 `upgrade rollback-check`，恢复升级前的完整备份，避免用旧版打开升级后的数据库。

#### 致谢

- [@Shallow-dusty](https://github.com/Shallow-dusty) - 提交隔离 Codex 图像生成配额限流的改进方案（#1224）。

---

<details>
<summary>部署方式、镜像标签与 13 项发行资产清单（点击展开）</summary>

### 镜像标签（Docker Hub / GHCR）

| 变体 | Docker Hub | GHCR | 说明 |
|---|---|---|---|
| **Slim（外接 CPA）** | `seakee/cpamp:latest`<br>`seakee/cpamp:slim`<br>`seakee/cpamp:2.0.5`<br>`seakee/cpamp:2.0`<br>`seakee/cpamp:2` | `ghcr.io/cpamp-hq/cpamp:latest`<br>`ghcr.io/cpamp-hq/cpamp:slim`<br>`ghcr.io/cpamp-hq/cpamp:2.0.5`<br>`ghcr.io/cpamp-hq/cpamp:2.0`<br>`ghcr.io/cpamp-hq/cpamp:2` | 仅包含 CPAMP，需对接外部 CPA `v8.1.29+` |
| **Full（内置 CPA `v8.1.29`）** | `seakee/cpamp:full`<br>`seakee/cpamp:2.0.5-full` | `ghcr.io/cpamp-hq/cpamp:full`<br>`ghcr.io/cpamp-hq/cpamp:2.0.5-full` | 一体化托管部署，内置 CLIProxyAPI `v8.1.29` |

```bash
# Docker Full（一体化托管部署）
docker pull seakee/cpamp:full
# 或锁定精确版本
docker pull seakee/cpamp:2.0.5-full

# Docker Slim（外接已有 CPA v8.1.29+）
docker pull seakee/cpamp:latest
# 或锁定精确版本
docker pull seakee/cpamp:2.0.5
```

> 1.x 旧镜像仓库 `seakee/cpa-manager-plus` 完全独立隔离；如需维持 1.x 维护线请使用 `seakee/cpa-manager-plus:1.14`（或 `:1`）。

### 发行资产（13 项）

- **六平台原生运行包**：
  - `cpamp-native-v2_v2.0.5_linux_amd64.tar.gz` / `cpamp-native-v2_v2.0.5_linux_arm64.tar.gz`
  - `cpamp-native-v2_v2.0.5_darwin_amd64.tar.gz` / `cpamp-native-v2_v2.0.5_darwin_arm64.tar.gz`
  - `cpamp-native-v2_v2.0.5_windows_amd64.zip` / `cpamp-native-v2_v2.0.5_windows_arm64.zip`
- **Linux 签名槽位更新包**：`cpamp-slot_v2.0.5_linux_amd64.tar.gz` / `cpamp-slot_v2.0.5_linux_arm64.tar.gz`
- **单文件离线面板与元数据**：`management.html`、`docker-compose.v2-embedded.yml`、`embedded-release-pairing.json`、`release-info.json`、`checksums.txt`

> `windows/arm64` 原生包当前由官方发布流程交叉编译并附带 PE 与 SHA-256 校验，尚未在实体 ARM64 Windows 设备上做全流程交互实测。

</details>

---

### 8.2.0.1 (2027-01-02)

CI 工作流维护
- chore(cliproxyapi): update PANEL_VERSION 2.0.3 → 2.0.4

---

### 8.2.0 (2027-01-01)

主程序 (router-for-me/CLIProxyAPI) 保持 v8.2.0，本次为依赖组件更新：

#### PANEL_VERSION (cpamp-hq/cpamp v2.0.4)
#### CPAMP v2.0.4

> **语言**：[English ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.4/docs/release-notes/v2.0.4-en.md) · [日本語 ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.4/docs/release-notes/v2.0.4-ja.md)
> **反馈与交流**：[GitHub Issues](https://github.com/cpamp-hq/cpamp/issues) · [Telegram 群](https://t.me/cpa_mp) · [QQ 群](https://qm.qq.com/q/p75iBd47Xc)

<!-- cpamp-update
{
  "summary": {
    "zh": "修复 CPA 8.2.0 下仪表盘刷新和账号凭证下载时的 404 错误。数据库索引优化可一键启动，CPA 更新说明更简洁。",
    "en": "Fixes dashboard refresh and credential download errors with CPA 8.2.0. Database index optimization now starts in one click, and CPA release notes are easier to scan.",
    "ja": "CPA 8.2.0 でダッシュボードの更新や認証ファイルのダウンロードに失敗する問題を修正しました。データベースのインデックス最適化をワンクリックで開始でき、CPA の更新内容も読みやすくなりました。"
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": "v2.0.0-beta.1",
    "upgrade_guide_url": "https://cpamp-docs.seakee.dev/operations/update.html"
  },
  "compatibility": {
    "minimum_cpa_version": "v8.1.29"
  }
}
-->

#### 本次版本重点

- 修复接入 CPA 8.2.0 后仪表盘、请求监控和用量分析刷新时的 404 错误。
- 未配置渠道时可正常刷新。渠道读取失败时会单独提示，并保留已有统计。
- 多密钥渠道的监控数据可正确对应到各个密钥。
- 账号列表和详情页可再次下载原始凭证文件，批量下载会分别统计成功和失败的数量。
- 外接 CPA 时可填写完整管理地址，安装和连接检查会保留反向代理的路径前缀。
- 确认 CPA 版本为 8.2 及以上时，管理请求失败后不再重试已移除的旧接口。
- 日志页可同时隐藏新版和旧版管理请求，包括经过反向代理的请求。
- 数据库索引优化可一键开始或重试，订阅模式的重连提示会提前显示。
- CPA 更新卡片改为按需展开说明，隐藏 Linux 和 FreeBSD 的通用下载提示。

#### 升级摘要

- 建议先升级 CPAMP，再升级 CPA 至 8.2.0。Full 版仍内置 CPA v8.1.29。
- 订阅模式下点击开始会立即优化并短暂重连，期间可能出现少量统计缺口。
- **从 v2.0.0–v2.0.3 或 v2 Beta / RC 升级**：`stable`、`rc` 与 `beta` 更新通道均会收到本版。Linux / Docker 可直接在「系统更新」安装签名更新，或切换至 `seakee/cpamp:latest`（Slim）/ `seakee/cpamp:full`（Full）或精确标签 `2.0.4` / `2.0.4-full`。Linux 用户级（`linux-user-external`）以及 macOS / Windows 原生部署请停机后使用对应架构原生包离线替换升级。
- **从 1.x 迁移**：请先将源 CPA 升级至 `v8.0.55+`（推荐 `v8.1.29+`），并使用受控迁移脚本执行；数据规模达到 512 MiB 以上时建议按提示评估 `--history-mode deferred` 缩短停机窗口。**切勿直接用 v2 挂载覆盖原 1.x `/data` 卷**。[升级与回退指南](https://cpamp-docs.seakee.dev/operations/update.html)
- 升级前请停止写入，完整备份数据目录、SQLite、`data.key`、配置和认证文件。回退前请运行 `upgrade rollback-check`，恢复升级前的完整备份，避免用旧版打开升级后的数据库。

#### 致谢

- [@8Hq7e](https://github.com/8Hq7e) - 反馈 CPA 8.2.0 下仪表盘刷新失败的问题（#1657）。

---

<details>
<summary>部署方式、镜像标签与 13 项发行资产清单（点击展开）</summary>

### 镜像标签（Docker Hub / GHCR）

| 变体 | Docker Hub | GHCR | 说明 |
|---|---|---|---|
| **Slim（外接 CPA）** | `seakee/cpamp:latest`<br>`seakee/cpamp:slim`<br>`seakee/cpamp:2.0.4`<br>`seakee/cpamp:2.0`<br>`seakee/cpamp:2` | `ghcr.io/cpamp-hq/cpamp:latest`<br>`ghcr.io/cpamp-hq/cpamp:slim`<br>`ghcr.io/cpamp-hq/cpamp:2.0.4`<br>`ghcr.io/cpamp-hq/cpamp:2.0`<br>`ghcr.io/cpamp-hq/cpamp:2` | 仅包含 CPAMP，需对接外部 CPA `v8.1.29+` |
| **Full（内置 CPA `v8.1.29`）** | `seakee/cpamp:full`<br>`seakee/cpamp:2.0.4-full` | `ghcr.io/cpamp-hq/cpamp:full`<br>`ghcr.io/cpamp-hq/cpamp:2.0.4-full` | 一体化托管部署，内置 CLIProxyAPI `v8.1.29` |

```bash
# Docker Full（一体化托管部署）
docker pull seakee/cpamp:full
# 或锁定精确版本
docker pull seakee/cpamp:2.0.4-full

# Docker Slim（外接已有 CPA v8.1.29+）
docker pull seakee/cpamp:latest
# 或锁定精确版本
docker pull seakee/cpamp:2.0.4
```

> 1.x 旧镜像仓库 `seakee/cpa-manager-plus` 完全独立隔离；如需维持 1.x 维护线请使用 `seakee/cpa-manager-plus:1.14`（或 `:1`）。

### 发行资产（13 项）

- **六平台原生运行包**：
  - `cpamp-v2.0.4-linux-amd64.tar.gz` / `cpamp-v2.0.4-linux-arm64.tar.gz`
  - `cpamp-v2.0.4-darwin-amd64.tar.gz` / `cpamp-v2.0.4-darwin-arm64.tar.gz`
  - `cpamp-v2.0.4-windows-amd64.zip` / `cpamp-v2.0.4-windows-arm64.zip`
- **Linux 签名槽位更新包**：`cpamp-linux-amd64-v2.0.4.tar.gz` / `cpamp-linux-arm64-v2.0.4.tar.gz`
- **单文件离线面板与元数据**：`management.html`、`docker-compose.v2-embedded.yml`、`embedded-release-pairing.json`、`release-info.json`、`checksums.txt`

> `windows/arm64` 原生包当前由官方发布流程交叉编译并附带 PE 与 SHA-256 校验，尚未在实体 ARM64 Windows 设备上做全流程交互实测。

</details>

---

### 8.2.0-build.1 (2027-01-01)

Dockerfile + rootfs 维护
- feat(cliproxyapi): add PANEL_MODE lite/full CPAMP v2 external control plane and update docs

---

### 8.2.0 (2027-01-01)

#### Changelog

- refactor(management)!: retire built-in v0 management endpoints (ac8a167c0)
- Merge pull request #9463 from router-for-me/api (e60c856f3)
- chore: update AGENTS.md (96d7d7bb7)


#### What's Changed
* refactor(management)!: retire built-in v0 management endpoints by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9463

#### PANEL_VERSION (seakee/CPA-Manager-Plus v2.0.3)
#### CPAMP v2.0.3

> 30 commits since v2.0.2 · 247 files changed

> **语言**：[English ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.3/docs/release-notes/v2.0.3-en.md) · [日本語 ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.3/docs/release-notes/v2.0.3-ja.md)
> **反馈与交流**：[GitHub Issues](https://github.com/cpamp-hq/cpamp/issues) · [Telegram 群](https://t.me/cpa_mp) · [QQ 群](https://qm.qq.com/q/p75iBd47Xc)

<!-- cpamp-update
{
  "summary": {
    "zh": "CPAMP v2.0.3 发布：Full Web 新增 9 幕沉浸式 2026 年度故事（支持每幕所见即所得 PNG 截图、黑卡海报与 8 秒高光视频本地导出，并附顶栏动效入口与 12–1 月仪表盘横幅），修复请求监控表 Claude 状态列行高异常，统一账号凭证可用性与配额窗口判断，改进客户端 User-Agent 识别与分类，明确网关重试与流式引导配置语义，并统一插件安装来源解析与全新重装校验。",
    "en": "CPAMP v2.0.3 release: introduces the 9-act interactive 2026 Annual Story in Full Web (with local WYSIWYG PNG snapshots per act, Obsidian Pass posters, 8-second highlight video export, topbar entry, and Dec–Jan Dashboard banner), fixes Claude status-column row height in Request Monitoring, unifies account credential availability and quota-window checks, improves client User-Agent prefix recognition and classification, clarifies gateway retry and stream bootstrap settings, and unifies plugin install source resolution and clean reinstall checks.",
    "ja": "CPAMP v2.0.3 を公開しました。Full Web に 9 幕構成のインタラクティブな 2026 年間ストーリー（各幕の PNG スナップショット、黒カードポスター、8 秒ハイライト動画のブラウザー内生成、上部ナビ入口および 12–1 月ダッシュボードバナー）を追加し、リクエスト監視テーブルの Claude 行高崩れ修正、再ログイン後の認証情報可用性・クォータ判定の統一、クライアント User-Agent の認識と分類改善、ゲートウェイ設定の明確化、およびプラグイン導入元解決とクリーン再インストール検証を統一しました。"
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": "v2.0.0-beta.1",
    "upgrade_guide_url": "https://cpamp-docs.seakee.dev/operations/update.html"
  },
  "compatibility": {
    "minimum_cpa_version": "v8.1.29"
  }
}
-->

#### 本次版本重点

- **2026 年度故事（Full Web 限定）（#1649）**：
  - 全新上线 **9 幕沉浸式 2026 年度故事**，串联全年首次点亮、Token 体量与缓存复用、年度主力模型竞猜、年度巅峰日、峰值并发节奏、全年算力总账、个人丝织徽章与终幕分享工作台。
  - 默认手动翻幕，支持每幕一键保存所见即所得高清 PNG 截图、直接带走年度小票截图、导出横/竖版高清黑卡海报以及浏览器本地录制 8 秒带配乐高光视频（全程本地渲染，不上传任何数据）。
  - 顶栏右上角新增轻量动效「2026 年度故事」入口（移动端自动收折为图标），并在每年 12–1 月于仪表盘首屏提供可关闭的季节性发现横幅；同时针对百万级用量库优化了缓存稳定性、单 Key 索引与高光扫描耗时预算，避免大库查看年度故事超时。
- **统一账号凭证可用性与配额窗口判断（#1642、#1645、#1570）**：
  - 分离正向可用判定边界与带日期的旧认证状态，修复同一账号在多工作空间重新登录或 CPA v8 自动续期后，闲置凭证仍误报「需重新登录」的问题。
  - 统一账号列表、顶部汇总指标、状态与配额区间筛选、排序及详情抽屉中的可用性与合并配额窗口口径，消除列表与统计、筛选结果不一致的现象。
- **改进客户端 User-Agent 前缀识别与归类（#1643）**：
  - 采用结构化 `Product/Version` 识别并降低通用浏览器外壳优先级，使 Codex Desktop、`codex_exec`、`@agentclientprotocol/codex-acp`、GeminiCLI、Cursor、WorkBuddy 等客户端在实时监控与用量分析中展示清晰前缀与准确分类，不再被误归为 `other` 或 `Mozilla/5.0`。
- **明确网关重试与流式引导配置语义（#1646）**：
  - 梳理并清晰呈现网关请求重试与流式启动相关配置项的含义和生效边界，减少配置误解。
- **修复请求监控表 Claude 状态列行高异常（#1652、#1650）**：
  - 移除实时请求列表状态徽章下方多余的内联配额诊断文字，使 Claude 请求行高与 Codex 等其他供应商保持一致，成功请求不再在状态列显示冗余超额提示。
- **统一插件安装来源解析与全新重装校验（#1647）**：
  - 统一「已安装插件」与「插件商店」的多来源同名插件解析规则，避免无关商店源短暂异常阻塞正常操作，同时防止冲突或未知来源条目被误降级为全新安装或静默改绑来源；补充全新重装与更新前后的状态校验、明确风险提示与分阶段失败反馈。

#### 升级摘要

- **从 v2.0.0–v2.0.2 或 v2 Beta / RC 升级**：`stable`、`rc` 与 `beta` 更新通道均会收到本版。Linux / Docker 可直接在「系统更新」安装签名更新，或切换至 `seakee/cpamp:latest`（Slim）/ `seakee/cpamp:full`（Full）或精确标签 `2.0.3` / `2.0.3-full`。Linux 用户级（`linux-user-external`）以及 macOS / Windows 原生部署请停机后使用对应架构原生包离线替换升级。
- **从 1.x 迁移**：请先将源 CPA 升级至 `v8.0.55+`（推荐 `v8.1.29+`），并使用受控迁移脚本执行；数据规模达到 512 MiB 以上时建议按提示评估 `--history-mode deferred` 缩短停机窗口。**切勿直接用 v2 挂载覆盖原 1.x `/data` 卷**。[升级与回退指南](https://cpamp-docs.seakee.dev/operations/update.html)
- **升级前备份与回退边界**：升级前请停止写入并完整备份数据目录、SQLite、`data.key`、配置与认证文件。本版新增的年度单 Key 查询索引采用延迟维护机制，不会阻塞大库正常启动；如需回退，请先通过 `upgrade rollback-check` 核查状态并恢复升级前完整备份，切勿让旧版本直接打开已升级数据库。

#### 致谢

- [@kai-wei-kfuse](https://github.com/kai-wei-kfuse) - 反馈同一账号多工作空间重登后闲置凭证误报需重新登录的问题（#1570）
- [@ste0815](https://github.com/ste0815) - 反馈请求监控页面 Claude 状态列配额文本导致行高异常的问题（#1650）

---

<details>
<summary>部署方式、镜像标签与 13 项发行资产清单（点击展开）</summary>

### 镜像标签（Docker Hub / GHCR）

| 变体 | Docker Hub | GHCR | 说明 |
|---|---|---|---|
| **Slim（外接 CPA）** | `seakee/cpamp:latest`<br>`seakee/cpamp:slim`<br>`seakee/cpamp:2.0.3`<br>`seakee/cpamp:2.0`<br>`seakee/cpamp:2` | `ghcr.io/cpamp-hq/cpamp:latest`<br>`ghcr.io/cpamp-hq/cpamp:slim`<br>`ghcr.io/cpamp-hq/cpamp:2.0.3`<br>`ghcr.io/cpamp-hq/cpamp:2.0`<br>`ghcr.io/cpamp-hq/cpamp:2` | 仅包含 CPAMP，需对接外部 CPA `v8.1.29+` |
| **Full（内置 CPA `v8.1.29`）** | `seakee/cpamp:full`<br>`seakee/cpamp:2.0.3-full` | `ghcr.io/cpamp-hq/cpamp:full`<br>`ghcr.io/cpamp-hq/cpamp:2.0.3-full` | 一体化托管部署，内置 CLIProxyAPI `v8.1.29` |

```bash
# Docker Full（一体化托管部署）
docker pull seakee/cpamp:full
# 或锁定精确版本
docker pull seakee/cpamp:2.0.3-full

# Docker Slim（外接已有 CPA v8.1.29+）
docker pull seakee/cpamp:latest
# 或锁定精确版本
docker pull seakee/cpamp:2.0.3
```

> 1.x 旧镜像仓库 `seakee/cpa-manager-plus` 完全独立隔离；如需维持 1.x 维护线请使用 `seakee/cpa-manager-plus:1.14`（或 `:1`）。

### 发行资产（13 项）

- **六平台原生运行包**：
  - `cpamp-v2.0.3-linux-amd64.tar.gz` / `cpamp-v2.0.3-linux-arm64.tar.gz`
  - `cpamp-v2.0.3-darwin-amd64.tar.gz` / `cpamp-v2.0.3-darwin-arm64.tar.gz`
  - `cpamp-v2.0.3-windows-amd64.zip` / `cpamp-v2.0.3-windows-arm64.zip`
- **Linux 签名槽位更新包**：`cpamp-linux-amd64-v2.0.3.tar.gz` / `cpamp-linux-arm64-v2.0.3.tar.gz`
- **单文件离线面板与元数据**：`management.html`、`docker-compose.v2-embedded.yml`、`embedded-release-pairing.json`、`release-info.json`、`checksums.txt`

> `windows/arm64` 原生包当前由官方发布流程交叉编译并附带 PE 与 SHA-256 校验，尚未在实体 ARM64 Windows 设备上做全流程交互实测。

</details>

---

### 8.1.44 (2026-12-31)

#### Changelog

- fix(pluginhost): re-arbitrate static executor model priority on refresh (af50119cc)
- fix(antigravity): add micro-retry and escalating backoff for transient 404 (49b2593c6)
- fix(claude): prevent wrong continuity predecessor on identical replies and refusals (69efc46fa)
- fix(gemini): validate compaction summary output before publishing usage (41681e2a5)
- fix(executor): validate compaction summaries before publishing usage (ace29b6a0)
- chore(codex): update client version to 0.180.0 (c56f8f375)
- chore: remove redundant CLAUDE.md pointer to AGENTS.md (7579374b5)


#### What's Changed
* test: fix go vet copylocks on dev by @KennethWKZ in https://github.com/router-for-me/CLIProxyAPI/pull/7252

#### New Contributors
* @KennethWKZ made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7252

---

### 8.1.43 (2026-12-31)

#### Changelog

- feat(auth): share OAuth reauthorization logic through the SDK (afbee6fe3)
- Merge pull request #9454 from router-for-me/auth (c4aacbfdb)


#### What's Changed
* feat(auth): share OAuth reauthorization logic through the SDK by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9454

---

### 8.1.42 (2026-12-31)

#### Changelog

- feat(executor): support responses compaction trigger on gemini (760ed40e0)
- fix(claude): isolate headerless continuity lineage across identical openings (c848039d0)
- feat(plugin): add API and SDK methods to refresh plugin model registrations (4192c0e5b)
- fix(antigravity): update Hub fallback and changelist map to 2.43.1 (1db26aa90)

#### PANEL_VERSION (seakee/CPA-Manager-Plus v2.0.2)
#### CPAMP v2.0.2

> 29 commits since v2.0.1 · 138 files changed

> **语言**：[English ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.2/docs/release-notes/v2.0.2-en.md) · [日本語 ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.2/docs/release-notes/v2.0.2-ja.md)
> **反馈与交流**：[GitHub Issues](https://github.com/cpamp-hq/cpamp/issues) · [Telegram 群](https://t.me/cpa_mp) · [QQ 群](https://qm.qq.com/q/p75iBd47Xc)

<!-- cpamp-update
{
  "summary": {
    "zh": "CPAMP v2.0.2 发布：实时监控与用量分析支持多选客户端 API Key 合并查看且切换无闪烁，模型价格支持手动重新关联并固定 models.dev 条目，网关 Payload 规则升级摘要、只读详情、变更对比、三方冲突与本地搜索体验，系统与网关配置控制栏支持滚动吸顶，新增 Linux 非 root 用户级独立外接 CPA 部署与只读回退核验，并进一步缩短大库 1.x 到 v2 升级耗时。",
    "en": "CPAMP v2.0.2 release: adds multi-key API key filtering with smooth transitions across Live Monitor and Usage Analytics, manual models.dev price re-association and pinning, richer Gateway payload rule inspection/diffs/3-way conflict comparison/search, sticky configuration control bars, Linux non-root user-mode external CPA deployment with read-only rollback verification, and faster 1.x-to-v2 large-database upgrades.",
    "ja": "CPAMP v2.0.2 を公開しました。リアルタイム監視・利用分析での複数クライアント API キー同時フィルタ、models.dev 料金の手動再関連付けと固定、ゲートウェイ Payload ルールの要約・閲覧専用詳細・差分・3 者競合比較・検索、設定コントロールバーのスクロール追従、Linux 非 root ユーザーモード外部 CPA 構成と読み取り専用ロールバック検証、および大規模 DB の 1.x→v2 移行高速化を含みます。"
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": "v2.0.0-beta.1",
    "upgrade_guide_url": "https://cpamp-docs.seakee.dev/operations/update.html"
  },
  "compatibility": {
    "minimum_cpa_version": "v8.1.29"
  }
}
-->

#### 本次版本重点

- **实时监控与用量分析支持多选客户端 API Key（#1626、#1207）**：
  - 将客户端 API Key 筛选升级为多选下拉器，支持一次勾选多个 Key 合并查看汇总、图表与明细，并支持 URL 参数分享、本地状态保留与分析洞察跨页钻取。
  - 同步优化多选切换过渡体验，勾选或切换 Key 时保持当前数据与列表稳定展示，消除整页骨架屏闪烁、列表闪空与下拉宽度跳动（#1639）。
- **模型价格支持重新关联并固定 `models.dev` 映射（#1634、#555、#1639）**：
  - 模型价格表新增行内「重新关联 `models.dev` 价格」入口，可搜索目录、对比输入/输出费率并固定映射（列表中显示 `models.dev · 已固定`），随时可一键恢复自动匹配；同时兼容读取不含新字段的旧版数据库价格表。
- **网关配置 Payload 规则体验全面升级（#1637、#1631、#1632）**：
  - 6 类规则（`default`、`default-raw`、`override`、`override-raw`、`filter`、`replace`）统一展示紧凑摘要（协议、匹配条件、操作标签与已配置参数预览），保留 JSON 数值/布尔/大整数与原始文本空白保真，并自动脱敏常见鉴权头与凭据字段。
  - 外部 CPA 只读模式下仍可点击展开查看完整规则详情且不暴露写入按钮；未保存变更弹窗完整展示纯 Payload 规则增删改移 Diff；并发修改冲突时提供「原始基线 / 最新远端 / 本地草稿」三方对比；新增本地规则搜索并提示折叠参数命中。
- **系统配置与网关配置控制栏滚动吸顶（#1629、#1620、#1625）**：
  - 桌面与平板端长页面滚动时操作控制栏自动吸顶，切换页签自动回顶；Panel Lite 可视化配置的左侧快捷导航动态适配吸顶高度与短视口，移动端自动退回静态布局。
- **Linux 非 root 用户级外接 CPA 原生部署与只读回退核验（#1636、#1627）**：
  - 新增面向普通 Linux 用户的 `linux-user-external` 无 root 部署模式，支持通过 `systemd --user` 托管 CPAMP 接管外部已运行 CPA，配套安装、1.x 迁移与离线整包升级脚本，并在首次配置向导中自动收窄为连接外部 CPA 模式。
  - 新增只读回退核验命令（`upgrade rollback-check`），回退 1.x 前可核查 v2 期间是否产生新用量并校验源备份完整性。
- **大库 1.x 到 v2 升级链路持续提速与依赖更新（#1630、#1633、#1635、#1611、#1638）**：
  - 消除升级复制与新归档包的重复 SHA-256 哈希校验，合并 `upgrade run` 预检与复制阶段的源库锁并支持独立 `upgrade preflight` 共享锁并发执行，收敛 `upgrade reconcile` 重复全量预检，显著减少大库停机耗时；同步升级 `js-yaml` 至 `4.3.3`。

#### 升级摘要

- **从 v2.0.0 / v2.0.1 或 v2 Beta / RC 升级**：`stable`、`rc` 与 `beta` 更新通道均会收到本版。Linux / Docker 可直接在「系统更新」安装签名更新，或切换至 `seakee/cpamp:latest`（Slim）/ `seakee/cpamp:full`（Full）或精确标签 `2.0.2` / `2.0.2-full`。Linux 用户级（`linux-user-external`）以及 macOS / Windows 原生部署请停机后使用对应架构原生包离线替换升级。
- **从 1.x 迁移**：请先将源 CPA 升级至 `v8.0.55+`（推荐 `v8.1.29+`），并使用受控迁移脚本执行；数据规模达到 512 MiB 以上时建议按提示评估 `--history-mode deferred` 缩短停机窗口。**切勿直接用 v2 挂载覆盖原 1.x `/data` 卷**。[升级与回退指南](https://cpamp-docs.seakee.dev/operations/update.html)
- **升级前备份与回退边界**：升级前请停止写入并完整备份数据目录、SQLite、`data.key`、配置与认证文件。本版兼容读取旧版 `model_prices` 表并自动补齐字段，无需手工迁移；如需回退，请先通过 `upgrade rollback-check` 核查状态并恢复升级前完整备份，切勿让旧版本直接打开已升级数据库。

#### 致谢

- [@crmky](https://github.com/crmky) - 提出支持手动重新关联 `models.dev` 模型价格的建议（#555）
- [@lpoto](https://github.com/lpoto) - 提出在监控与用量分析中合并查看多个客户端 API Key 的建议（#1207）
- [@arrenxxxxx](https://github.com/arrenxxxxx) - 持续提供大库 1.x 到 v2 迁移耗时与锁争用排查反馈（#1611）
- [@lzlQWQ](https://github.com/lzlQWQ) - 提出优化配置页滚动与操作体验的建议（#1620）
- [@tuandtb0801](https://github.com/tuandtb0801) - 提交配置控制栏滚动吸顶的改进思路与初版 PR（#1625）
- [@ramonmi](https://github.com/ramonmi) - 提出 Linux 非 root 用户级原生部署需求（#1627）
- [@hurleychin](https://github.com/hurleychin) - 反馈并提交网关 Payload 规则摘要显示已配置参数的改进（#1631、#1632）

---

<details>
<summary>部署方式、镜像标签与 13 项发行资产清单（点击展开）</summary>

### 镜像标签（Docker Hub / GHCR）

| 变体 | Docker Hub | GHCR | 说明 |
|---|---|---|---|
| **Slim（外接 CPA）** | `seakee/cpamp:latest`<br>`seakee/cpamp:slim`<br>`seakee/cpamp:2.0.2`<br>`seakee/cpamp:2.0`<br>`seakee/cpamp:2` | `ghcr.io/cpamp-hq/cpamp:latest`<br>`ghcr.io/cpamp-hq/cpamp:slim`<br>`ghcr.io/cpamp-hq/cpamp:2.0.2`<br>`ghcr.io/cpamp-hq/cpamp:2.0`<br>`ghcr.io/cpamp-hq/cpamp:2` | 仅包含 CPAMP，需对接外部 CPA `v8.1.29+` |
| **Full（内置 CPA `v8.1.29`）** | `seakee/cpamp:full`<br>`seakee/cpamp:2.0.2-full` | `ghcr.io/cpamp-hq/cpamp:full`<br>`ghcr.io/cpamp-hq/cpamp:2.0.2-full` | 一体化托管部署，内置 CLIProxyAPI `v8.1.29` |

```bash
# Docker Full（一体化托管部署）
docker pull seakee/cpamp:full
# 或锁定精确版本
docker pull seakee/cpamp:2.0.2-full

# Docker Slim（外接已有 CPA v8.1.29+）
docker pull seakee/cpamp:latest
# 或锁定精确版本
docker pull seakee/cpamp:2.0.2
```

> 1.x 旧镜像仓库 `seakee/cpa-manager-plus` 完全独立隔离；如需维持 1.x 维护线请使用 `seakee/cpa-manager-plus:1.14`（或 `:1`）。

### 发行资产（13 项）

- **六平台原生运行包**：
  - `cpamp-v2.0.2-linux-amd64.tar.gz` / `cpamp-v2.0.2-linux-arm64.tar.gz`
  - `cpamp-v2.0.2-darwin-amd64.tar.gz` / `cpamp-v2.0.2-darwin-arm64.tar.gz`
  - `cpamp-v2.0.2-windows-amd64.zip` / `cpamp-v2.0.2-windows-arm64.zip`
- **Linux 签名槽位更新包**：`cpamp-linux-amd64-v2.0.2.tar.gz` / `cpamp-linux-arm64-v2.0.2.tar.gz`
- **单文件离线面板与元数据**：`management.html`、`docker-compose.v2-embedded.yml`、`embedded-release-pairing.json`、`release-info.json`、`checksums.txt`

> `windows/arm64` 原生包当前由官方发布流程交叉编译并附带 PE 与 SHA-256 校验，尚未在实体 ARM64 Windows 设备上做全流程交互实测。

</details>

---

### 8.1.41-build.1 (2026-12-30)

主程序 (router-for-me/CLIProxyAPI) 保持 v8.1.41，本次为依赖组件更新：

#### PANEL_VERSION (seakee/CPA-Manager-Plus v2.0.1)
#### CPAMP v2.0.1

> 47 commits since v2.0.0 · 82 files changed

> **语言**：[English ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.1/docs/release-notes/v2.0.1-en.md) · [日本語 ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.1/docs/release-notes/v2.0.1-ja.md)
> **反馈与交流**：[GitHub Issues](https://github.com/cpamp-hq/cpamp/issues) · [Telegram 群](https://t.me/cpa_mp) · [QQ 群](https://qm.qq.com/q/p75iBd47Xc)

<!-- cpamp-update
{
  "summary": {
    "zh": "CPAMP v2.0.1 维护版发布：大幅优化大库额度详情查询与后台维护写锁开销，全面改进 1.x 到 v2 迁移期间的实时进度心跳、停机前大库引导与一次性容器健康检查误报，修复运行态页面状态展示、外接模式冗余请求、监控价格同步以及弹窗滚动锁与输入法按键误触发问题。",
    "en": "CPAMP v2.0.1 maintenance release: speeds up quota detail queries on large databases and trims idle background database work, adds live progress and pre-stop large-database guidance while fixing false unhealthy worker flags during 1.x-to-v2 migration, and resolves runtime state clarity, monitoring price sync, scroll lock, and IME key handling issues.",
    "ja": "CPAMP v2.0.1 保守リリースを公開しました。大規模データベースでのクォータ詳細表示と待機時のバックグラウンド負荷を大幅に軽減し、1.x からの移行時のリアルタイム進捗表示・停止前ガイド・一時コンテナの誤検知を改善したほか、ランタイム状態表示、料金同期、スクロールロック、IME キー処理の不具合を修正しています。"
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": "v2.0.0-beta.1",
    "upgrade_guide_url": "https://cpamp-docs.seakee.dev/operations/update.html"
  },
  "compatibility": {
    "minimum_cpa_version": "v8.1.29"
  }
}
-->

#### 本次版本重点

- **大库额度查询与后台维护性能优化**：为长期账号的额度候选快照查询补齐专用索引并收窄扫描范围（#1592），显著缩短大库下额度详情打开耗时；同时降低空闲清理、血缘历史查询、失败历史回填重试及已取消网关等待请求的无效磁盘 I/O 与锁争用。
- **1.x 到 v2 迁移体验与状态可见性全面改善（#1611）**：
  - 迁移命令行在预检、备份复制、恢复与对账阶段通过标准错误流持续输出阶段提示、字节/行数进度与每 10 秒心跳，不再长时间静默；同步修复 Linux 原生迁移脚本在标准错误有输出时丢失预检阻断摘要的问题。
  - 禁用 Docker 一次性迁移与存储检查容器继承的服务健康检查，消除迁移期间临时容器误报 `unhealthy`（正式运行容器继续保留原健康检查）。
  - Docker 升级脚本在停止旧版 Manager 前增加源库体积估算与大库延迟回填（`--history-mode deferred`）引导，并在托管模式下提前校验目标镜像是否包含内置 CPA，避免停机后才发现镜像选错。
- **运行态页面更准确、外接模式更轻量**：清晰区分「当前网关状态未知」与「上次已就绪状态」，将模型首读与刷新限定在当前活跃会话内；外接 CPA 模式下减少冗余状态探测请求。
- **界面交互与监控数据修复**：
  - 被动后台轮询不再打断正在加载的账号额度详情，待当前读取结束后再合并补读一次；手动刷新仍可立即生效。
  - 修复中文/日文/韩文输入法选词或取消候选按 `Esc`/`Enter` 时误关弹窗、抽屉或下拉选项的问题。
  - 修复弹窗/抽屉关闭后页面残留滚动锁或主内容区嵌套滚动异常，并修复切换路由后监控模型价格与分析视图同步不一致的问题。

#### 升级摘要

- **从 v2.0.0 或 v2 Beta / RC 升级**：`stable`、`rc` 与 `beta` 更新通道均会收到本版。Linux / Docker 可直接在「系统更新」安装签名更新，或切换至 `seakee/cpamp:latest`（Slim）/ `seakee/cpamp:full`（Full）或精确标签 `2.0.1` / `2.0.1-full`。macOS / Windows 原生部署请停机后使用对应架构原生包替换。
- **从 1.x 迁移**：请先将源 CPA 升级至 `v8.0.55+`（推荐 `v8.1.29+`），并使用受控迁移脚本执行；数据规模达到 512 MiB 以上时可按停机前提示考虑 `--history-mode deferred` 缩短停机窗口。**切勿直接用 v2 挂载覆盖原 1.x `/data` 卷**。[升级与回退指南](https://cpamp-docs.seakee.dev/operations/update.html)
- **升级前备份与回退边界**：升级前请停止写入并完整备份数据目录、SQLite、`data.key`、配置与认证文件。本版首次启动会自动补齐额度快照索引，无需手工迁移；如需回退，请恢复升级前的完整备份，切勿让旧版本直接打开已升级数据库。

#### 致谢

- [@adamllll](https://github.com/adamllll) - 反馈长期账号额度详情慢查询（#1592），并提交修复被动后台轮询打断在途额度详情加载的改进（#1596）
- [@arrenxxxxx](https://github.com/arrenxxxxx) - 详细反馈大库 Docker 迁移静默与临时容器健康检查误报问题（#1611）

---

<details>
<summary>部署方式、镜像标签与 13 项发行资产清单（点击展开）</summary>

### 镜像标签（Docker Hub / GHCR）

| 变体 | Docker Hub | GHCR | 说明 |
|---|---|---|---|
| **Slim（外接 CPA）** | `seakee/cpamp:latest`<br>`seakee/cpamp:slim`<br>`seakee/cpamp:2.0.1`<br>`seakee/cpamp:2.0`<br>`seakee/cpamp:2` | `ghcr.io/cpamp-hq/cpamp:latest`<br>`ghcr.io/cpamp-hq/cpamp:slim`<br>`ghcr.io/cpamp-hq/cpamp:2.0.1`<br>`ghcr.io/cpamp-hq/cpamp:2.0`<br>`ghcr.io/cpamp-hq/cpamp:2` | 仅包含 CPAMP，需对接外部 CPA `v8.1.29+` |
| **Full（内置 CPA `v8.1.29`）** | `seakee/cpamp:full`<br>`seakee/cpamp:2.0.1-full` | `ghcr.io/cpamp-hq/cpamp:full`<br>`ghcr.io/cpamp-hq/cpamp:2.0.1-full` | 一体化托管部署，内置 CLIProxyAPI `v8.1.29` |

```bash
# Docker Full（一体化托管部署）
docker pull seakee/cpamp:full
# 或锁定精确版本
docker pull seakee/cpamp:2.0.1-full

# Docker Slim（外接已有 CPA v8.1.29+）
docker pull seakee/cpamp:latest
# 或锁定精确版本
docker pull seakee/cpamp:2.0.1
```

> 1.x 旧镜像仓库 `seakee/cpa-manager-plus` 完全独立隔离；如需维持 1.x 维护线请使用 `seakee/cpa-manager-plus:1.14`（或 `:1`）。

### 发行资产（13 项）

- **六平台原生运行包**：
  - `cpamp-v2.0.1-linux-amd64.tar.gz` / `cpamp-v2.0.1-linux-arm64.tar.gz`
  - `cpamp-v2.0.1-darwin-amd64.tar.gz` / `cpamp-v2.0.1-darwin-arm64.tar.gz`
  - `cpamp-v2.0.1-windows-amd64.zip` / `cpamp-v2.0.1-windows-arm64.zip`
- **Linux 签名槽位更新包**：`cpamp-linux-amd64-v2.0.1.tar.gz` / `cpamp-linux-arm64-v2.0.1.tar.gz`
- **单文件离线面板与元数据**：`management.html`、`docker-compose.v2-embedded.yml`、`embedded-release-pairing.json`、`release-info.json`、`checksums.txt`

> `windows/arm64` 原生包当前由官方发布流程交叉编译并附带 PE 与 SHA-256 校验，尚未在实体 ARM64 Windows 设备上做全流程交互实测。

</details>

---

### 8.1.41 (2026-12-30)

#### Changelog

- fix(interactions): emit function_call.id and synthesize paired call_id for Gemini requests (cd7b7500b)
- Merge pull request #9397 from sususu98/fix/gemini-interactions-function-call-id-9396 (faf2aadf6)
- fix(interactions): preserve explicit tool ID pairing in mixed-ID Gemini waves (e464365cf)
- fix(claude): align billing header and continuity with 2.1.354 (84cdca5a2)
- fix(interactions): emit function_call id and pair synthesized Gemini tool IDs (cea0e34d3)
- fix(auth): recognize codex_vscode user agent in Codex SIWC bypass (e509a69f0)
- fix(codex): stop account fallback after completed compaction summary error (ba140c4da)
- fix(stream): preserve paired terminal errors after post-error cancel (c4d071d1c)
- fix(stream): respect skipped plugin ID in stream chunk history policy (8f212c1ea)
- fix(claude): return thread_not_found for unknown thread previous_message_id (ef88620a5)
- fix(claude): preserve trailing user prompt in shared currentDate text blocks (ca3da71e2)


#### What's Changed
* fix(interactions): emit function_call.id and synthesize paired call_id for Gemini requests by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9397

#### PANEL_VERSION (seakee/CPA-Manager-Plus v2.0.0)
#### CPAMP v2.0.0

> 2802 commits since v1.14.14 · 3837 files changed · 基于已验证的 `v2.0.0-rc.8` 冻结发布

> **语言**：[English ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.0/docs/release-notes/v2.0.0-en.md) · [日本語 ->](https://github.com/cpamp-hq/cpamp/blob/v2.0.0/docs/release-notes/v2.0.0-ja.md)
> **反馈与交流**：[GitHub Issues](https://github.com/cpamp-hq/cpamp/issues) · [Telegram 群](https://t.me/cpa_mp) · [QQ 群](https://qm.qq.com/q/p75iBd47Xc)

<!-- cpamp-update
{
  "summary": {
    "zh": "CPAMP v2.0.0 正式版发布，全面采用 MIT 许可并正式对接 CLIProxyAPI v8（内置 v8.1.29）。支持托管/外接双模式部署、六平台原生运行包与签名槽位在线更新、全周期用量采集与多维监控、插件扩展平台以及从 1.x 受控迁移。1.x 稳定线保持独立隔离，有限维护至 2027-03-30。",
    "en": "CPAMP v2.0.0 GA is now available under the MIT license with CLIProxyAPI v8 support (bundling v8.1.29). It delivers managed and external deployment modes, six-platform native packages with signed online slot updates, high-reliability usage accounting and monitoring, an extensible plugin platform, and controlled migration from 1.x. The 1.x maintenance line remains isolated through 2027-03-30.",
    "ja": "CPAMP v2.0.0 正式版（GA）を MIT ライセンスで公開しました。CLIProxyAPI v8（v8.1.29 同梱）に完全対応し、マネージド／外部接続の 2 形態、6 プラットフォーム向けネイティブパッケージと署名付きオンラインスロット更新、高信頼の利用量集計・監視、プラグイン拡張基盤、1.x からの安全な移行手順を提供します。1.x 保守ラインは独立して維持され、2027-03-30 まで限定保守されます。"
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": "v2.0.0-beta.1",
    "upgrade_guide_url": "https://cpamp-docs.seakee.dev/operations/update.html"
  },
  "compatibility": {
    "minimum_cpa_version": "v8.1.29"
  }
}
-->

#### 本次版本重点

- **全面支持 CLIProxyAPI v8 与托管/外接双模式**：适配 CLIProxyAPI v8 管理接口与路由模型；`full` 镜像继续内置 CLIProxyAPI `v8.1.29` 实现开箱即用，`slim` 镜像与原生二进制支持外接独立 CPA `v8.1.29+`。
- **六平台原生运行包与签名在线更新**：同步提供 Linux / macOS / Windows（`amd64` / `arm64`）六平台原生包及 Panel Lite 离线单文件 `management.html`；Linux 与 Docker 部署支持签名槽位在线更新与自动健康回滚。
- **高并发用量采集、配额与全景监控**：支持实时订阅批量落盘、执行标识去重与高并发写锁让路，显著降低突发流量漏录风险；提供多工作空间、精确计费定价、Codex 等供应商配额周期监控及历史归档查询。
- **插件扩展体系与 MIT 许可**：开放原生插件安装与运行能力，配合官方与社区插件商店按需扩展管理面板；仓库与发行制品全面采用 MIT 许可。
- **与 1.x 完全隔离并支持受控迁移**：v2 使用独立镜像仓库（`seakee/cpamp` / `ghcr.io/cpamp-hq/cpamp`）与独立更新通道，**不会**自动覆盖运行中的 1.x 容器或数据卷；支持通过专用迁移脚本将 `v1.14.x` 数据（含大库延迟历史回填）安全迁移到 v2 并保留原卷只读备份。

#### 升级摘要

- **从 v2 Beta / RC 升级**：`stable`、`rc` 与 `beta` 更新通道均会收到本版。Linux / Docker 可直接在「系统更新」安装签名更新，或切换至 `seakee/cpamp:latest`（Slim）/ `seakee/cpamp:full`（Full）或精确标签 `2.0.0` / `2.0.0-full`。macOS / Windows 原生部署请停机后使用对应架构原生包替换。
- **从 1.x 迁移与维护周期**：1.x 稳定通道（`seakee/cpa-manager-plus:1.14` / `:1`，`:latest` 冻结保留在 1.x）继续独立运行并提供 90 天有限维护至 **`2027-03-30`**。迁移到 v2 请务必先将源 CPA 升级至 `v8.0.55+`（推荐 `v8.1.29+`），再按受控迁移脚本执行，**切勿直接用 v2 挂载覆盖原 1.x `/data` 卷**。[升级与回退指南](https://cpamp-docs.seakee.dev/operations/update.html)
- **升级前备份与回退边界**：升级前请停止写入并完整备份数据目录、SQLite、`data.key`、配置与认证文件。如需回退，请恢复升级前的完整备份，切勿让旧版本直接打开已升级数据库。
- **发行基线说明**：`v2.0.0` 基于已验证的 `v2.0.0-rc.8` 冻结构建，仅包含正式版发布流程与文档链接收尾，未引入未验证的运行时行为变更。

#### 致谢

感谢所有在 v2 Beta 与 RC 周期中参与测试、提交日志与提出建议的社区成员，特别感谢 [@piqiuni](https://github.com/piqiuni) 在 RC 阶段提供详实的突发流量对账数据与脱敏日志（#1586）。

---

<details>
<summary>部署方式、镜像标签与 13 项发行资产清单（点击展开）</summary>

### 镜像标签（Docker Hub / GHCR）

| 变体 | Docker Hub | GHCR | 说明 |
|---|---|---|---|
| **Slim（外接 CPA）** | `seakee/cpamp:latest`<br>`seakee/cpamp:slim`<br>`seakee/cpamp:2.0.0`<br>`seakee/cpamp:2.0`<br>`seakee/cpamp:2` | `ghcr.io/cpamp-hq/cpamp:latest`<br>`ghcr.io/cpamp-hq/cpamp:slim`<br>`ghcr.io/cpamp-hq/cpamp:2.0.0`<br>`ghcr.io/cpamp-hq/cpamp:2.0`<br>`ghcr.io/cpamp-hq/cpamp:2` | 仅包含 CPAMP，需对接外部 CPA `v8.1.29+` |
| **Full（内置 CPA `v8.1.29`）** | `seakee/cpamp:full`<br>`seakee/cpamp:2.0.0-full` | `ghcr.io/cpamp-hq/cpamp:full`<br>`ghcr.io/cpamp-hq/cpamp:2.0.0-full` | 一体化托管部署，内置 CLIProxyAPI `v8.1.29` |

```bash
# Docker Full（一体化托管部署）
docker pull seakee/cpamp:full
# 或锁定精确版本
docker pull seakee/cpamp:2.0.0-full

# Docker Slim（外接已有 CPA v8.1.29+）
docker pull seakee/cpamp:latest
# 或锁定精确版本
docker pull seakee/cpamp:2.0.0
```

> 1.x 旧镜像仓库 `seakee/cpa-manager-plus` 完全独立隔离；如需维持 1.x 维护线请使用 `seakee/cpa-manager-plus:1.14`（或 `:1`）。

### 发行资产（13 项）

- **六平台原生运行包**：
  - `cpamp-v2.0.0-linux-amd64.tar.gz` / `cpamp-v2.0.0-linux-arm64.tar.gz`
  - `cpamp-v2.0.0-darwin-amd64.tar.gz` / `cpamp-v2.0.0-darwin-arm64.tar.gz`
  - `cpamp-v2.0.0-windows-amd64.zip` / `cpamp-v2.0.0-windows-arm64.zip`
- **Linux 签名槽位更新包**：`cpamp-linux-amd64-v2.0.0.tar.gz` / `cpamp-linux-arm64-v2.0.0.tar.gz`
- **单文件离线面板与元数据**：`management.html`、`docker-compose.v2-embedded.yml`、`embedded-release-pairing.json`、`release-info.json`、`checksums.txt`

> `windows/arm64` 原生包当前由官方发布流程交叉编译并附带 PE 与 SHA-256 校验，尚未在实体 ARM64 Windows 设备上做全流程交互实测。

</details>

---

### 8.1.40 (2026-12-28)

#### Changelog

- fix(auth): align pool cooldown reset fields with earliest recovery (a0d7e29db)
- fix(vertex): sanitize wrapped AI Studio thought signatures on Google Vertex hosts (4a4c4c70c)
- fix(codex): normalize inline input_audio to audio_url for OpenAI API hosts (feeed5ea6)
- fix(auth): preserve and expose credential last_refresh across lifecycle and restarts (9bde388a8)
- fix(antigravity): preserve unescaped HTML characters in normalized systemInstruction (4c87b054c)

---

### 8.1.39 (2026-12-27)

#### Changelog

- fix(auth): back off proportionally when proactive refreshes cannot extend token expiry (91168178b)
- perf(translator): cache Antigravity stream tool-name maps once per stream (187a335d3)
- fix(responses): close stale WS session and keep plugin prewarm local on HTTP fallback (cee201df9)
- fix(responses): renumber sequence_number after filtering private stream events (edad474f6)
- feat(management): return auth_id from v8 oauth status for claude, antigravity, and devin (cccfc44d1)
- fix(codex): omit Connection: close on isolated HTTP/1.1 refresh transport (a1b052066)
- fix(auth): prevent no-op refresh for Claude credentials without refresh tokens (987252cfc)
- fix(translator): unlock registry before invoking token count callback (2d1c17cc6)
- feat(translator): expose standard OpenAI Responses registry in builtin SDK package (c1748b220)
- fix(claude): align cloaked request top-level key order with native Claude Code (18107b36f)
- refactor(auth): centralize refresh eligibility in credential check (db67acdac)
- feat(auth): allow plugin renewal of owned credentials (de55e21bd)
- feat(sdk): add injectable model catalog source (c98cb68ac)
- refactor(sdk): extract model catalog publication to sdk (8403b26bc)
- refactor(antigravity): centralize account-track handling in sdk (86f3327eb)
- fix(antigravity): allow account track on configured proxy (e87fbc62e)
- fix(antigravity): fix onboarding track and alias grants (76f546d37)
- Merge pull request #9371 from router-for-me/sdk (20412b44b)
- fix(gemini): isolate server-side tool thought signatures from functionCall replay (3fd0027da)


#### What's Changed
* feat(sdk): expose shared auth refresh and model catalog rules by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9371

---

### 8.1.38 (2026-12-25)

#### Changelog

- fix(responses): preserve anthropic refusal details in streams (fff94cf33)
- fix(api,client): forward caller_scope metadata on direct auth selection routes (102632748)
- fix(translator,util): preserve functionDeclarations casing and lowercase Protobuf schema types (f0e334a41)
- feat(claude): preserve Gemini thoughtSignature in is-compat mode (06675a4b7)
- feat(claude): make the minimum native client version configurable (a1acccd48)
- test(util): record the reviewed session hasher scratch write (c3f69e849)
- fix(openai): prevent terminal SSE headers from overriding payload type (2dcb868ce)
- perf(claude): index request body once when building upstream headers (b76f0ac03)
- fix(antigravity): align Unified OAuth scoped refresh, refusal fallback, and Account-Track guards (#9280) (2ce2c934c)
- feat(usage): expose observed upstream targets per attempt (1f5fe7cce)
- feat(session): extract official Antigravity CLI systemInstruction conversation ID (#9313) (a78e23ba2)
- fix(claude): key unconfirmed cloaked date pins on caller-scoped session UUID (d535b7610)
- fix(auth): preserve passive quota observations across disable and re-enable updates (41c5a7007)


#### What's Changed
* fix(antigravity): align Unified OAuth scoped refresh, refusal fallback, and Account-Track guards by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9280
* feat(session): extract official Antigravity CLI systemInstruction conversation ID by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9313

---

### 8.1.37 (2026-12-23)

#### Changelog

- docs(readme): add CPA Deck to the community projects list (255507fde)
- feat(devin): discover model limits and capabilities in the catalog fetcher (3802d4961)
- docs(readme): clarify CPA Deck use cases and native integrations (b1ce7d0eb)
- feat(copilot): add Gemini Helium to the model catalog (6705c845b)
- fix(copilot): preserve xhigh for Gemini Helium (5fce87f52)
- Merge pull request #9237 from ZenithSeraph/codex/add-cpa-deck-to-community-projects (37cc1c0b3)
- Merge pull request #9267 from ririnto/fix/copilot-gemini-helium (6f620a6e5)
- Merge pull request #9236 from oovz/codex/devin-catalog-discovery (7e879aa0e)
- feat(devin): update model catalog capabilities and token limits (5329abc59)
- test(devin): align resolver tests with updated Devin catalog thinking levels (a25fe92df)
- fix(auth): synchronize credential classification with metadata updates (235d00d13)
- fix(claude): scope derived deterministic prompt IDs to credential and session (de9cd278b)
- fix(antigravity,gemini): avoid sibling bypass signatures and tag stream diagnostics (8dbe34fb5)


#### What's Changed
* docs(readme): add CPA Deck to the community projects list by @ZenithSeraph in https://github.com/router-for-me/CLIProxyAPI/pull/9237
* feat(copilot): add Gemini Helium to the model catalog by @ririnto in https://github.com/router-for-me/CLIProxyAPI/pull/9267
* feat(devin): discover model limits and capabilities in the catalog fetcher by @oovz in https://github.com/router-for-me/CLIProxyAPI/pull/9236

#### New Contributors
* @ZenithSeraph made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/9237
* @ririnto made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/9267
* @oovz made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/9236

---

### 8.1.36 (2026-12-22)

#### Changelog

- fix(logging): render request and response headers in deterministic key order (57ce2a168)
- perf(codex): avoid unnecessary original payload snapshots for unmatched rules (5e7e63c37)
- perf(codex): stream Responses ojson.Doc request bodies without full serialization (f8b89971b)
- feat(claude): support Opus 5.6 and Sonnet 5.6 model capabilities (0a50e3490)
- Merge pull request #9248 from janburzinski/add-claude-5-6-support (ea43987e6)
- fix(claude): preserve thinking on provider-prefixed 5.6 tool requests (bdf1abd31)
- feat(registry): add claude opus and sonnet 5.6 models (9f425eddf)
- feat(claude): enable native web search for Opus and Sonnet models (9163c0f07)
- feat(antigravity): support Unified OAuth login, dual-client refresh, and Account-Track header (#9245) (8a6dcb9b8)
- fix(claude): bump Claude Code CLI fingerprint baseline to 2.1.354 (afd385216)
- fix(claude): keep 2.1.321 floor for explicit 2.1.351 baselines (497d7c025)
- Merge pull request #9262 from pcordon/fix/claude-fingerprint-2-1-354 (6e03abe14)
- fix(registry): sort available models deterministically in buildAvailableModelsLocked (49290bdec)


#### What's Changed
* feat(claude): support Opus 5.6 and Sonnet 5.6 model capabilities by @janburzinski in https://github.com/router-for-me/CLIProxyAPI/pull/9248
* feat(antigravity): support Unified OAuth login and dual-client token refresh by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9245
* fix(claude): bump Claude Code CLI fingerprint baseline to 2.1.354 by @pcordon in https://github.com/router-for-me/CLIProxyAPI/pull/9262

#### New Contributors
* @janburzinski made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/9248
* @pcordon made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/9262

---

### 8.1.35 (2026-12-21)

#### Changelog

- perf(codex): reuse canonical websocket frame and avoid re-framing on write retry (a5624fe75)
- perf(session): avoid request-sized allocations when deriving session IDs (1d02cfde0)
- perf(auth): avoid full payload copies in Antigravity request classification (f7286dbea)
- perf(logging): stream error log request bodies and deferred API requests (96c567ee3)

---

### 8.1.33 (2026-12-20)

#### Changelog

- feat(codex): translate Responses SDK Persistent requests for Codex OAuth (0545bd09a)
- fix(codex): refresh Persistent reminders and preserve SDK turn budgets (f43c96fd6)
- fix(executor): strip persistent state from compaction (56eaf7974)
- Merge pull request #9187 from router-for-me/persistent (cf354bbb0)
- fix(codex): rename collaboration namespaces for incremental message tools (04920b21a)
- perf(codex): avoid duplicate request serialization across translator and executor (38bebf425)
- fix(openai): diagnose apply_patch rejections and recover complete bare patches (eaa493953)


#### What's Changed
* feat(codex): translate Responses SDK Persistent requests for Codex OAuth by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9187

---

### 8.1.32 (2026-12-20)

#### Changelog

- fix(images): select image protocol per provider for shared models (7182d7a0b)
- fix(antigravity): reject stale Claude tool replay identity (#9131) (af7123d2f)
- fix(interactions): translate Gemini toolConfig.functionCallingConfig and Interactions ToolChoiceConfig (#9147) (91ea857ef)
- fix(interactions): gate Devin tool filtering in Responses translator on Devin models or replay context (#9148) (6cebfadec)
- fix(interactions): include separate total_thought_tokens in OpenAI Chat and Responses output usage (#9149) (b1a927eb0)
- fix(interactions): register TokenCount transformers for Gemini and Claude and support Interactions count extraction (#9150) (c8d050dce)
- fix(interactions): emit Claude message_stop on interaction.completed without requiring [DONE] (#9151) (41203cec0)
- fix(usage): detect Interactions streaming token events for plugin TTFT (#9152) (dc2183628)
- fix(interactions): normalize stop and stop_sequences in Responses translator (#9153) (cf92723a9)
- fix(interactions): map safety and refusal finish reasons to Claude refusal stop_reason (#9157) (7b0d43f1e)
- fix(interactions): convert multimodal Responses tool outputs to Interactions content blocks (#9158) (bf9c80423)
- fix(interactions): unify tool_choice to official Google Interactions ToolChoiceConfig (#9160) (a768332ba)
- fix(interactions): align audio tool outputs, Gemini/Codex tool filtering, and Claude error events with official specs (#9163) (b8fa00a33)
- fix(management): reuse issued SIWC client ID during reauthorization (518b5cfe3)
- feat(models): enable configuration updates for GPT-6.2 Astra entries (77ef3837a)
- fix(codex): honor configured OAuth user-agent during cloaking (b54209217)
- fix(claude): prepend ML-DSA signature algorithms to 2.1.351 ClientHello specs (04727dfc4)
- fix(interactions): map tool parameters to parametersJsonSchema and strip dangling $refs (#9171) (bfcd4bdbb)
- fix(interactions): prefer generation_config.tool_choice over top-level fallback in Codex translator (#9174) (1d94e297f)
- fix(interactions): use canonical FindInteractionsToolChoice precedence in Gemini translator (#9175) (fc607fdb6)
- fix(interactions): avoid converting named mcp_server and tool_search tools to Codex functions (#9176) (f59e64243)
- fix(interactions): normalize Responses audio tool outputs to official Interactions MIME types (#9177) (cbc3eaad5)
- fix(interactions): map official Interactions error.code to Claude SSE error types (#9178) (29b900997)
- fix(codex): derive prompt cache keys from session headers (f0c45db88)
- fix(claude): strip zero-length text blocks before forwarding messages (ffbb016cb)
- perf(codex): reduce memory allocations for large Responses requests (bdfbde680)


#### What's Changed
* fix(antigravity): reject stale Claude tool replay identity by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9131
* fix(interactions): translate Gemini toolConfig.functionCallingConfig and Interactions ToolChoiceConfig by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9147
* fix(interactions): gate Devin tool filtering in Responses translator on Devin models or replay context by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9148
* fix(interactions): include separate total_thought_tokens in OpenAI Chat and Responses output usage by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9149
* fix(interactions): register TokenCount transformers for Gemini and Claude and support Interactions count extraction by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9150
* fix(interactions): emit Claude message_stop on interaction.completed without requiring [DONE] by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9151
* fix(usage): detect Interactions streaming token events for plugin TTFT by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9152
* fix(interactions): normalize stop and stop_sequences in Responses translator by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9153
* fix(interactions): map safety and refusal finish reasons to Claude refusal stop_reason by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9157
* fix(interactions): convert multimodal Responses tool outputs to Interactions content blocks by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9158
* fix(interactions): unify tool_choice to official Google Interactions ToolChoiceConfig by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9160
* fix(interactions): align audio tool outputs, Gemini/Codex tool filtering, and Claude error events with official specs by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9163
* fix(interactions): map tool parameters to parametersJsonSchema and strip dangling $refs by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9171
* fix(interactions): prefer generation_config.tool_choice over top-level fallback in Codex translator by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9174
* fix(interactions): use canonical FindInteractionsToolChoice precedence in Gemini translator by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9175
* fix(interactions): avoid converting named mcp_server and tool_search tools to Codex functions by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9176
* fix(interactions): normalize Responses audio tool outputs to official Interactions MIME types by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9177
* fix(interactions): map official Interactions error.code to Claude SSE error types by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9178

---

### 8.1.31 (2026-12-17)

#### Changelog

- fix(plugins): stabilize Windows native ABI v2 bridge (4bcc50d0f)

---

### 8.1.29-build.1 (2026-12-17)

rootfs 维护
- fix(workbuddy2api-hub,s6): adapt v2.7.7 layout/gateway and halt container on S6 permanent failure

---

### 8.1.29 (2026-12-16)

#### Changelog

- feat(codex): support opt-in MP4 uploads and server-side video reads for Responses (d07379abc)
- fix(codex): stop video replay even when a continue rule matches (4d69fd02c)
- fix(codex): let caller cancellation govern upload finalization (2e4afffeb)
- fix(codex): propagate caller cancellation to video session cleanup (c30d3a73d)
- fix(responses): resolve video providers using the base thinking model (42c486614)
- fix(home): send negotiated heartbeats and keep the failover target (dc0c5a7ed)
- fix(home): renew heartbeats during command probe (702272c4b)
- feat(models): enable native web search for GPT-6.2 and fix Sol descriptions (534ab5d94)
- feat(management): support raw stored config reads on /v8/management/config.yaml (f31bdc4f4)
- Merge pull request #9106: add opt-in Codex OAuth video reads (5eebc6db8)
- feat(plugins): add session binding advisor capability (21ecb7150)
- fix(codex): validate hosted video identity and frames before dispatch (9e2394a49)
- Merge PR #9106 with hosted Codex video validation and regression fixes (74fca0ac5)
- feat(codex): add configurable extra Codex client User-Agents (fa312c2be)
- feat(management): expose v8 plugin runtime routes and atomic scoped invocation (fada88f23)
- Merge pull request #9115 from router-for-me/sql (90fd830df)
- feat(plugins): report session binding advisor outcomes (be4991ff3)


#### What's Changed
* feat(codex): support opt-in MP4 uploads and server-side video reads for Responses by @claudio-yallaplay in https://github.com/router-for-me/CLIProxyAPI/pull/9106
* fix(home): send negotiated heartbeats and keep the failover target by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9115

#### New Contributors
* @claudio-yallaplay made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/9106

---

### 8.1.28 (2026-12-16)

#### Changelog

- perf(websocket): avoid copying merged response transcripts (70dca671f)
- fix(gemini): preserve filtered usage metadata for Gemini and Claude streams (72cc50e4f)
- feat(codex): use client catalog for effort updates (7b9234d6f)
- Merge pull request #9102 from router-for-me/codex (52ec44668)
- Merge pull request #8546 from trungdlp/trduong/perf-websocket-transcript (719f91c63)
- feat(googleultra): apply credential-wide cooldown for monthly quota exhaustion (9d1df84a5)
- fix(openai): relay responses tool-result images to user messages (d039fe22e)
- fix(auth): allow S0 standby OAuth refresh during active upstream traffic and log deferrals (da8269242)
- refactor(sdk): extract Codex effort updates (365b0e929)


#### What's Changed
* feat(codex): use client catalog for effort updates by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9102
* perf(websocket): avoid copying merged response transcripts by @trungdlp in https://github.com/router-for-me/CLIProxyAPI/pull/8546

#### New Contributors
* @trungdlp made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/8546

#### PANEL_VERSION (seakee/CPA-Manager-Plus v1.14.14)
#### CPA Manager Plus v1.14.14

> 11 commits · 23 files changed · +9144 / -163

> **语言**：[English →](https://github.com/seakee/CPA-Manager-Plus/blob/v1.14.14/docs/release-notes/v1.14.14-en.md)
>
> **反馈与交流**：[GitHub Issues](https://github.com/cpamp-hq/cpamp/issues) · [Telegram 交流群](https://t.me/cpa_mp) · [QQ 交流群](https://qm.qq.com/q/p75iBd47Xc)

<!-- cpamp-update
{
  "summary": {
    "zh": "规范管理代理请求路径与 HTTP 方法校验、完善凭据状态与配置更新一致性、优化配置保存请求读取顺序并统一插件代理请求体大小与编码校验；新增全站防搜索引擎收录配置（robots.txt、HTML noindex 与 X-Robots-Tag 响应头）并统一浏览器标题为 CPAMP。",
    "en": "Standardizes management proxy request-path and HTTP method validation, refines credential-status and configuration update consistency, validates authentication before decoding configuration saves, and applies bounded request-body size and encoding checks across plugin proxy routes; adds default search-engine de-indexing rules (robots.txt, HTML noindex, and X-Robots-Tag headers) and unifies browser page titles to CPAMP."
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": null,
    "upgrade_guide_url": "https://github.com/seakee/CPA-Manager-Plus/releases/tag/v1.14.14"
  },
  "compatibility": {
    "minimum_cpa_version": "v7.3.4"
  }
}
-->

#### Overview

v1.14.14 是 1.x 稳定维护版本，重点规范管理代理、凭据变更与配置保存接口的请求校验和请求体大小上限，并为管理面板默认增加防搜索引擎抓取配置。本版本不包含 v2 架构变更。

#### Highlights

### 管理代理、凭据变更与请求体处理优化

- **规范化代理请求路径与方法校验**：统一在管理代理、模型列表与插件代理入口校验规范请求路径与允许的 HTTP 方法，收敛协议头、信息态响应与尾部头转发处理，并对连续失败的调用方鉴权请求进行频次控制。
- **完善凭据状态与 API Key 配置更新一致性**：细化凭据文件上传、字段修改、状态切换及分类 API Key 配置更新的范围校验与并发串行处理，保持局部凭据操作与配置读写的一致性。
- **优化配置读取顺序与请求体大小上限**：`PUT /usage-service/config` 在读取请求体前先完成管理员身份校验并采用 `64 KiB` 请求体上限；插件管理 JSON 解析与插件静态资源请求统一采用 `256 KiB` 请求体上限（保留管理员非 JSON 流式上传兼容性），凭据字段更新采用 `10 MiB` 上限，对未启用的压缩 `Content-Encoding` 返回 `415 Unsupported Media Type` 并及时回收超限未读连接。

### 防搜索引擎收录与页面标题统一

- **全站默认禁止搜索引擎索引（#1388、#1391）**：新增 `/robots.txt`（`Disallow: /`）、面板 HTML `noindex, nofollow, noarchive, nosnippet` 元标签以及全路由单值 `X-Robots-Tag: noindex, nofollow, noarchive, nosnippet` 响应头，避免管理面板被搜索引擎抓取收录。
- **统一页面标题（#1388）**：将管理面板浏览器标签页默认标题统一为 `CPAMP`。

#### Upgrade Notes

- 建议先备份 SQLite 用量数据库、`data.key` 与配置文件，再按常规 1.x 方式拉取 `v1.14.14` 镜像或替换二进制重启升级；无需额外数据迁移或重配凭据。
- 完整 Muse / Meta 功能的最低 CPA 兼容基线保持 **v7.3.4+**；1.x 继续沿用 `seakee/cpa-manager-plus` 稳定通道，不会自动迁移至 v2 Beta。

#### 致谢

- **Qedix by Qohere**（[@qedix](https://github.com/qedix) — https://qedix.qohere.ai ）— 反馈管理代理请求路径与方法处理相关问题。
- [@naroSEC](https://github.com/naroSEC) — 反馈请求体大小限制与流读取处理相关问题。

---

### 8.1.27 (2026-12-15)

#### Changelog

- feat(sdk): expose shared credential and probe helpers (4c365e1bd)
- Merge pull request #9089 from router-for-me/sdk (466d4c96b)


#### What's Changed
* feat(sdk): expose shared credential and probe helpers by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9089

#### PANEL_VERSION (seakee/CPA-Manager-Plus v1.14.13)
#### CPA Manager Plus v1.14.13

> **语言**：[English →](https://github.com/seakee/CPA-Manager-Plus/blob/v1.14.13/docs/release-notes/v1.14.13-en.md)
>
> **反馈与交流**：[GitHub Issues](https://github.com/cpamp-hq/cpamp/issues) · [Telegram 交流群](https://t.me/cpa_mp) · [QQ 交流群](https://qm.qq.com/q/p75iBd47Xc) · [安全问题私密反馈](https://github.com/cpamp-hq/cpamp/security/advisories/new)

<!-- cpamp-update
{
  "summary": {
    "zh": "修复大体积用量库新增及同步模型价格时的写锁超时、Collector 在 SQLite 写入竞争下的批次丢失风险、Codex 五小时额度巡检阈值及 Antigravity Effort 模型价格匹配和误报；升级 Go 1.26.12，优化 iOS 主屏幕与浏览器标签页图标并加固 1.x 发布渠道与恢复机制。",
    "en": "Fixes large-database model-price save and sync timeouts, collector batch-loss risk under SQLite contention, Codex five-hour inspection thresholds, and Antigravity effort-model pricing and false mismatch warnings; updates Go to 1.26.12, improves iOS home-screen and browser-tab icons, and hardens 1.x release-channel isolation and recovery."
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": null,
    "upgrade_guide_url": "https://github.com/seakee/CPA-Manager-Plus/releases/tag/v1.14.13"
  },
  "compatibility": {
    "minimum_cpa_version": "v7.3.4"
  }
}
-->

#### Overview

v1.14.13 是 1.x 稳定维护版本，重点修复大体积用量库下的价格保存与采集可靠性问题，提升 Codex 巡检和 Antigravity 模型统计准确性，并加固发布基础设施。本版本不包含 v2 架构变更。

#### Highlights

### 用量采集与大数据库稳定性

- **修复大库模型价格保存及同步超时（#1352 / #1353）**：为完整历史场景下的历史用量证明及汇总版本更新设置明确工作量上限。无法在预算内证明可安全原地更新时，提交价格并交由现有后台重建流程处理，避免在写事务内进行无界扫描。保留已归档历史的原有安全限制。
- **增强 Collector 写入可靠性（#1332 A / #1337）**：SQLite 写入竞争、可恢复持久化失败或采集任务切换时，保留待处理批次并优先完成持久化后再继续拉取；补充待处理批次、重试与异常提交诊断及有界退出处理。此机制为进程内保护，不承诺进程崩溃后恢复内存中的数据，也不包含 #1332 的长期 Projection / FTS 保留策略变更。

### 额度巡检与模型准确性

- **修复 Codex 五小时额度巡检（#862 / #1362）**：五小时或长周期窗口任一达到配置的使用率阈值即可触发禁用；恢复时要求参与判断的窗口均低于阈值。无需新增配置。
- **修复 models.dev 声明式 Effort 价格匹配（#1342 / #1372）**：常规匹配无结果且官方基础模型唯一、明确声明对应思考等级时，允许该变体继承基础模型价格。保留精确匹配、手动价格和来源优先级，不对未声明或非 Effort 后缀做通用剥离。
- **修复 Antigravity 实时监控模型不匹配误报（#1343 / #1373）**：仅当执行器、响应基础模型及独立思考等级证据一致时，将 Effort 后缀变体识别为等价模型；实际模型替换仍会告警，原始响应模型仍可查看。

### 安全、视觉与发布维护

- **Go 安全升级（#1339）**：更新至 Go 1.26.12。
- **iOS 主屏幕图标优化（#1357）**：增大图标内部标志比例，减少多余留白，使固定到主屏幕后的视觉比例更协调。
- **浏览器标签页图标优化（#1380）**：采用独立 64×64 光学适配 SVG 与 16/32/48px ICO 回退图标，增强小尺寸下的视觉重量、清晰度和深浅色对比，并优化 Chromium / Firefox 的 SVG 优先与回退行为。此项不改变 iOS 主屏幕、PWA、桌面或应用内 Logo。
- **发布基础设施加固（#1346、#1366、#1370、#1374）**：强化 1.x 与 v2 发布渠道隔离、发布授权、失败恢复、更新索引校验及 PR 目标分支治理，为后续维护分支交付做好准备。

#### Upgrade Notes

- 从 v1.14.12 沿用 1.x 更新方式升级并重启，建议升级前备份用量数据库和配置；本版本不要求额外数据库迁移、重建凭证或转换配置格式。
- 大库价格变更可能触发后台汇总重建；请留意重建及采集状态，避免把后台费用重算视为价格保存失败。
- 完整 Muse / Meta 功能的 CPA 最低兼容基线保持 **v7.3.4+**；具体上游能力取决于 CPA 版本。1.x 依赖既有 Management API，请在升级 CPA 前确认接口兼容性，不要盲目升级至不兼容版本。
- 继续使用 1.x 稳定发布通道与既有镜像 `seakee/cpa-manager-plus`，v2 Beta 保持独立通道，本次升级不会自动迁移至 v2。

#### 社区问题反馈与优化线索

感谢 [@a12110](https://github.com/a12110)（#1352）、[@MariaPaypoint](https://github.com/MariaPaypoint)（#1332）、[@bogorad](https://github.com/bogorad)（#1342、#1343）及 [@Bob6474](https://github.com/Bob6474)（#862）提供的生产场景、复现和诊断线索。

#### Acknowledgements

感谢 [@beimou888](https://github.com/beimou888) 贡献 Codex 巡检、Effort 价格匹配及模型不匹配修复（#1362、#1372、#1373）。

---

### 8.1.25 (2026-12-14)

#### Changelog

- docs(readme): announce retirement of v0 management api (176af06af)
- feat(claude): support opt-in gzip compression for upstream request bodies (57bf18124)
- fix(auth): preserve explicit auth_kind across file-backed credential loaders (4481f7901)

---

### 8.1.24 (2026-12-13)

#### Changelog

- fix(meta): preserve successful usage after websocket closure (b1230f96e)
- fix(codex): omit audio input modality from embedded gpt-5.5 baseline catalog entry (762ad7c36)
- fix(translator): reject unsupported video_url parts in chat to codex requests (19e651fa5)
- fix(codex): normalize inline input_audio to audio_url for ChatGPT Codex backend (3401d71e7)
- fix(antigravity): update Hub fallback and changelist map to 2.40.0 (78cea79d3)
- fix(antigravity): honor request-scoped continue rules on 403 validation required (7936d66dc)
- test(store): disable git auto-maintenance on bare test remote repositories (51c650abd)
- fix(codex): skip automatic image_generation injection for muse models (8c4728797)
- fix(claude): use inline tool_addition for mid-conversation tools (4f105a70e)
- refactor(config): share credential groups and execution options (599adaa53)
- refactor(auth): share scheduler, retry and session binding rules (5fb04c4c1)
- refactor(auth): share credential lookup and model alias resolution (2c267f3e0)
- refactor(auth): share failure classification and cooldown decisions (c3c60b9d6)
- fix(home): forward credential outcomes without duplicating usage (d48653e10)
- fix(auth): preserve quota resets when merging credential feedback (a3055755c)
- fix(auth): reconcile restored cooldowns with published model routes (283de4e64)
- refactor(auth): share refresh scheduling and failure handling (bfb0697f7)
- fix(codex): acknowledge refreshes after the authoritative save (38397e40c)
- refactor(codex): share outer and SIWC grant rotation (51ed56021)
- refactor(auth): share Antigravity and Google Ultra token exchanges (6544ed867)
- feat(auth): expose built-in provider refresh through the SDK (5446ef0d5)
- refactor(auth): reuse provider login completion across hosts (4fe407069)
- refactor(auth): share OAuth file metadata and routing defaults (e9a10936b)
- feat(codex): control client catalog input_modalities from models.json (4c9f73cde)
- Merge pull request #9050 from router-for-me/feat/shared-credential-rules (6460c126a)
- fix(auth): validate credential model aliases strictly (677f175aa)
- Merge pull request #9052 from router-for-me/auth (07e4a28a9)
- refactor(codex): share HTTP request cleanup and prompt cache resolution (9a737bfa4)
- feat(codex): support opt-in HTTP-to-WebSocket transport conversion (39c5cfcec)
- test(codex): cover HTTP-to-WebSocket conversion and credential routing (9316c9a2f)
- fix(codex): honor WebSocket cancellation and propagate session context (ad0d73a23)
- Merge pull request #9049 from sususu98/feat/codex-http-to-websockets (0fd262fb1)
- feat(auth): share credential validation, routing and OAuth flows through the SDK (0b7bcbd21)
- chore(docker): set default timezone to Asia/Shanghai (2966ab11c)
- fix(auth): preserve nested prefixes on single plugin credentials during PATCH (cc6a59b37)
- fix(auth): honor the caller's HTTP client for xAI browser token exchange (f01bcc8f7)
- fix(management): route SIWC callbacks to v8 endpoint in Codex port 1455 forwarder (b3849b339)
- feat(devin): add GPT-6.3 Astra, Ergo 1.0, and SWE-2.1 Priority models (22b2f790b)
- Merge pull request #9064 from router-for-me/feat/credential-sdk-parity (e465cf4fd)


#### What's Changed
* refactor(auth): share credential rules between standalone and Home by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9050
* fix(auth): validate credential model aliases strictly by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9052
* feat(codex): support opt-in HTTP-to-WebSocket transport conversion by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/9049
* feat(auth): share credential validation, routing and OAuth via SDK by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9064

---

### 8.1.23 (2026-12-13)

#### Changelog

- feat(vertex): support per-model context length overrides (4cadbf1e4)
- feat(codex): add persistent and ultra mode support (d059100f2)
- Merge pull request #9023 from router-for-me/codex-persistent (84bb67335)
- feat(vertex): stream function call arguments for responses and native gemini (60c4f9a73)


#### What's Changed
* feat(codex): add persistent and ultra mode support by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/9023

---

### 8.1.22 (2026-12-12)

#### Changelog

- fix(claude): keep global cache scope valid after cloaking moves system blocks (30828f57b)
- Merge pull request #9003 from BleedingDev/upstream/claude-global-cache-scope (15838b4ae)
- fix(claude): isolate OpenCode child session date pins using x-opencode-session-id (9a48d9549)
- feat(codex): add GPT-6.3-Astra to the model catalog (ffe3be244)
- fix(codex): remove GPT-6.3-Astra from the model catalog (e6a095940)
- fix(codex): inherit reasoning effort in websocket usage records (f54522960)


#### What's Changed
* fix(claude): keep global cache scope valid after cloaking moves system blocks by @BleedingDev in https://github.com/router-for-me/CLIProxyAPI/pull/9003

#### New Contributors
* @BleedingDev made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/9003

---

### 8.1.20 (2026-12-10)

#### Changelog

- fix(auth): scope signed-history replay guard to Antigravity attempts (2d4b635df)
- fix(antigravity): inherit static web search for thinking variants (a5f818fb6)
- feat(auth): add Google AI Ultra OAuth login flow (8aaf875c8)

---

### 8.1.19 (2026-12-09)

#### Changelog

- fix(examples): restore buildable go.sum for claude-web-search-router plugin (76804cecd)
- fix(examples): restore web search router build after rebase (5e9704539)
- fix(codex): preserve active websocket turn attempt context on Home stream error invalidation (50c994ce1)
- perf(claude): avoid quadratic root lookups when stripping tool_use provenance fields (eb589ad97)
- Merge pull request #5944 from lihongyuan99/fix/example-claude-web-search-router-go-sum (66b9a20b6)
- fix(management,cliproxy): include discovered OAuth plugin candidates in v8 model definitions (9e3ef93d1)
- fix(antigravity): allow mid-request failover for scrubbable thought signatures (96fcbaa9b)
- feat(models): add Meta Muse Ember 1.1 model definition (13e1e0182)
- fix(gemini): surface in-band SSE error frames with upstream status (44c9b4e06)


#### What's Changed
* fix(examples): restore buildable go.sum for claude-web-search-router plugin by @lihongyuan99 in https://github.com/router-for-me/CLIProxyAPI/pull/5944

#### New Contributors
* @lihongyuan99 made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/5944

#### PANEL_VERSION (seakee/CPA-Manager-Plus v1.14.12)
#### CPA Manager Plus v1.14.12

> 31 commits · 135 files changed · +16811 / -866

> **语言**：[English →](https://github.com/seakee/CPA-Manager-Plus/blob/v1.14.12/docs/release-notes/v1.14.12-en.md)
>
> **反馈与交流**：[GitHub Issues](https://github.com/cpamp-hq/cpamp/issues) · [Telegram 交流群](https://t.me/cpa_mp) · [QQ 交流群](https://qm.qq.com/q/p75iBd47Xc) · [安全问题私密反馈](https://github.com/cpamp-hq/cpamp/security/advisories/new)

<!-- cpamp-update
{
  "summary": {
    "zh": "大幅优化大体积用量库下的 24 小时监控摘要、历史归档清理和模型价格更新性能；新增未用模型价格原地更新、价格覆盖不完整优雅降级与按小时定向修复能力；修复跨提供商模型归因偏差、缓存迁移后部分归档校验失败与远程管理密钥浏览器自动填充覆盖问题，并同步刷新 1.x 全套品牌图标与深浅色视觉素材。",
    "en": "Improves large-database 24h monitoring summaries, archive cleanup, and model-price update performance; adds in-place updates for unused models, graceful degradation when pricing coverage is incomplete, and targeted hourly identity repair; fixes cross-provider model attribution, post-migration partial archive verification, and browser autofill overwrites on the management secret key, alongside refreshed 1.x brand icons and visual assets."
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": null,
    "upgrade_guide_url": "https://github.com/seakee/CPA-Manager-Plus/releases/tag/v1.14.12"
  },
  "compatibility": {
    "minimum_cpa_version": "v7.3.4"
  }
}
-->

#### Overview

v1.14.12 是 1.x 稳定维护版本，重点解决大体积用量数据库在监控查询、历史归档清理、模型价格维护和用量归因中的高频稳定性与性能问题，同时加固远程管理密钥编辑体验并刷新全套品牌视觉素材。本版本不包含 v2 架构改造。

#### Highlights

### 性能与稳定性（大体积用量库）

- **24 小时监控摘要与活跃天数显著提速（#1312）**：将监控摘要的分桶统计与按时区活跃天数计算直接下沉到数据库执行，明显降低大体积用量库查询超时与内存峰值。
- **历史归档分批清理提速（#1318）**：改为直接按归档索引分批推进删除，并在清理开始前完成统一完整性检查，消除百万级历史记录清理时的反复全量扫描与长时间写锁。
- **模型价格同步减锁与保留历史兼容（#1310）**：模型价格变更后的费用重算支持从已保留的历史汇总数据按小批次恢复，减少空闲期间的数据库写锁竞争，避免价格同步或归档清理时界面长时间卡顿。
- **未用模型价格原地更新（#1320）**：新增、删除或调整从未产生过历史用量的模型价格时，直接原地完成版本更新，不再触发耗时全量重算，也解除归档清理后无法维护未使用模型价格的限制。

### 用量统计与维护修复

- **价格覆盖不完整时优雅降级（#1311）**：当部分历史时间段费用覆盖不完整、但核心调用与 Token 统计正常可用时，用量分析与监控中心不再返回 HTTP 500；界面将保留核心统计并明确提示受影响范围，同时隐藏不可靠的费用汇总金额。
- **新增历史小时汇总定向修复工具（#1319）**：提供管理员接口与离线维护命令（`repair-usage-hourly-identity`），默认以只读演练模式检查历史模型归属偏差，确认后再按受影响小时定向原子修复，无需全量重建数据库。
- **修复跨提供商模型归因偏差（#1303）**：修正「提供商概览」中的 Top 模型与「提供商 × 模型」分布统计——即使同一 API Key 跨多个提供商路由，各提供商也只展示自身真实调用的模型；同时区分未归属的空白提供商与字面名称 `"Unknown"`。
- **修复缓存迁移后的部分归档校验与失败恢复（#1302）**：完成缓存计费数据迁移的数据库现可正常通过按截止时间的部分归档校验；归档阶段遇错时保留清晰错误信息并自动释放维护锁，不再陷入无法恢复的卡死状态。

### 配置安全与界面刷新

- **防止浏览器自动填充覆盖远程管理密钥（#1278）**：可视化配置编辑器中的远程管理密钥输入框默认保持锁定并抑制密码管理器自动填充，仅在明确点击「设置/替换密钥」后才允许修改，避免保存其他设置时密钥被静默覆盖。
- **品牌图标与视觉素材刷新（#1308）**：统一更新 1.x 全套 Logo、Web 深浅色品牌素材与浏览器 Favicon，改善深色背景边缘清晰度与图标几何一致性。
- **发布流程维护（#1274、#1276）**：修正仓库迁移后的 1.x GHCR 镜像认证与发布恢复校验逻辑，无运行时行为变化。

#### Upgrade Notes

- 从 v1.14.11 按原 1.x 更新方式升级并重启即可，无需迁移数据库、重建凭证或转换配置格式；建议升级前做好备份。
- 如历史大库曾遇到“定价覆盖不完整”提示，升级后可先在「用量分析」查看降级诊断范围，必要时按文档使用演练模式检查并按小时定向修复（详见 [CPAMP 1.x 文档](https://cpamp-docs.seakee.dev/)）。
- 对于多 GB 级历史用量库，建议定期执行归档清理并配合离线压缩，避免外部工具反复全量拉取原始调用明细导致宿主机内存压力过大。
- 完整 Muse / Meta 功能的 CPA 最低兼容基线保持 **v7.3.4+**；特定上游能力仍取决于所用 CPA 版本。
- 本版本继续使用 1.x 稳定发布通道及既有镜像 `seakee/cpa-manager-plus`。v2 Beta 保持独立发布通道，不会通过本次更新自动迁移。

#### 社区问题反馈与优化线索

感谢以下社区成员提供真实生产场景诊断、问题报告与优化思路，推动了本版本多项大库稳定性修复：

- [@arkthinker](https://github.com/arkthinker) — 在 #1239 中指出大库归档分批删除的全量反连接性能瓶颈并提出优化思路。
- [@HuiCheng](https://github.com/HuiCheng)（#647）、[@YiHui-Liu](https://github.com/YiHui-Liu)（#1081）、[@junxin367](https://github.com/junxin367)（#1106）、[@shiyebushihua](https://github.com/shiyebushihua)（#1121）、[@caoshuisi](https://github.com/caoshuisi)（#1127）、[@Janenesome](https://github.com/Janenesome)（#1215）、[@piqiuni](https://github.com/piqiuni)（#1233） — 反馈大体积用量库查询、归档、定价同步与统计归因问题并提供复现线索。

#### Acknowledgements

- [@lanslot4n93r](https://github.com/lanslot4n93r) — 贡献远程管理密钥防浏览器自动填充覆盖保护（#1278）。

---

### 8.1.18 (2026-12-08)

#### Changelog

- fix(claude): emit empty tools array for cloaked sdk-cli requests (4264d35a8)
- fix(interactions): hoist leading system/developer responses items and scope Devin sanitizer (012b0eb04)
- fix(translator): handle codex message phase and separate visible messages (93ee0b484)
- feat(codex): support per-credential disable-image-generation override (a44702efb)
- fix(codex): preserve explicit pending tool calls across intervening messages (c8c22496b)
- feat(pluginhost): support Responses compaction for non-Responses plugin executors (5780455b2)
- fix(antigravity): recognize all credits balance exhaustion reasons (c06193870)
- fix(antigravity): parse resets-in durations and LocalizedMessage retry hints on 429 (60be7d9ea)
- fix(devin): stream Claude messages content once thinking signature completes (78d0f22f4)
- fix(util): reconcile shared property constraints across anyOf and oneOf branches (5bb82b203)
- fix(store): preserve pre-send classification for object refresh probes and add unconditional mode (0a553ae08)
- fix(codex): treat subscription sharing usage limit as account quota 429 (4b6f627dd)

---

### 8.1.17 (2026-12-06)

#### Changelog

- fix(translator): extract multimodal Interactions function_result media into functionResponse.parts (032fa3857)
- fix(auth): fix TOS refresh disablement, lock ordering, and bulk refresh status filter (5aafdb448)
- fix(claude): align x-claude-code header casing, order, and tool-provenance beta slot (53e6d28df)
- fix(antigravity): rotate non-agent failover request IDs and preserve existing declaration parameters (1e9aa8e86)
- fix(antigravity): refresh expiring tokens before direct loadCodeAssist credits probes (63a45ee18)
- fix(registry): deduplicate per-client model registrations in ModelRegistry (cd81979d0)
- fix(antigravity): hoist compact continuation snake_case envelope fields and normalize max-tokens candidates (b6594dd17)
- fix(util): handle type-array nulls, numeric array types, and mixed required arrays in Gemini schema cleaner (3390e40c6)
- fix(copilot): filter codex_app automation_update on grok responses route (c1e6bf4ee)
- fix(routing): prefer explicitly registered auto model aliases (086f20f9f)
- fix(copilot): preserve number tool schemas for OpenAI Responses models (a72e72b38)
- fix(antigravity): reuse verified pre-binding credentials on management v8 re-login (3a2656d66)
- fix(antigravity): preserve terminal finishReason and model role during non-stream aggregation (3ef605182)
- fix(antigravity): guard EOF shell flush, synthetic max tokens, and compaction validation (c8cc2abdb)
- fix(antigravity): propagate project discovery upstream attempts and error metadata (64e7647d4)
- fix(antigravity): normalize CountTokens payload and guard request-only policy errors (0d88003c7)
- feat(compaction): allow plugins to take over compaction summaries (089e8a9d6)
- fix(antigravity): require object checks and snake_case support in function response normalization (c444c5926)
- fix(antigravity): preserve thinking_config flags before canonical cleanup (69a298973)
- fix(antigravity): handle numeric and whitespace forced tool modes in Claude 5.5 structured output (51bc9b0d2)
- fix(auth): sync post-refresh stream auth and avoid empty_stream cooldown on canceled bootstrap (0956c97c7)
- fix(auth): preserve credential lockouts on reconcile and canonicalize provider keys (bb6c99c3d)
- fix(antigravity): isolate per-ID hierarchy ownership, deterministic cold keepalive remaps, and progress counting (bb6d38a84)
- fix(auth): clone existing model states and quota before update reconciliation (fa0442307)
- fix(cliproxy): skip warm registry replacement and stop cold auto discovery in lazy Antigravity catalog (3422c3f6d)
- fix(auth): project registry states for all cooldown updates (0cf8a35ff)
- fix(codex): complete request header passthrough for HTTP and WebSocket (b2e9927fc)

---

### 8.1.16 (2026-12-05)

#### Changelog

- fix(translator): check IsObject across all Gemini sendable part fields (a15c8f243)
- fix(auth): auto-disable Claude credentials on account_on_hold OAuth refresh errors (e171b9ec8)
- fix(claude): strip trailing User-Agent fields in passthrough entrypoint fallback (a48831a90)
- feat(kvstore): add configurable sync mode and ttl refresh threshold (1d16ee482)
- fix(antigravity): preserve local signature ownership on canceled ctx and tighten bound request scan (fbee96576)
- fix(antigravity): ignore inbound X-Goog-User-Project in AICode quota project resolution (198229833)
- fix(antigravity): use status-aware TOS parsing in credits probes and support flat details on 429 capacity checks (a9eeb938c)
- fix(antigravity): remap prompt_id on failover and preserve scoped cross-account marking (9194754d2)
- fix(antigravity): harden thought signature scrubbing and ownership validation (99eb4a3bd)
- fix(antigravity): normalize v1internal message hashing, empty-auth session IDs, and proxy pool token scopes (6c779d14a)
- fix(antigravity): handle 401 token expiry, aicode scope failover, and canceled stream terminal errors (1d5b73899)
- fix(antigravity): harden reasoning replay cache validation, tombstone TTL, and signature writeback (94b066ba1)
- fix(auth): record transient refresh failures and harden block and stream checks (4957c31ca)
- fix(antigravity): handle snake_case aliases and numeric tool mode (424368255)
- fix(session): handle ProtoJSON null fields, extraContent signatures, and omitted Gemini roles (957ac8f34)
- fix(signature): normalize Gemini sanitizer role/tool checks and Claude thinking fallback (fb08bedfe)
- fix(antigravity): retain request-scoped config on token refresh and harden SSE usage filtering (cc281aab4)
- fix(antigravity): guard grounding rewriteUri against AICode hosts and cache HEAD fallback (59d61d024)
- test(util): record reviewed local UUID copies in no-copy invariant guard (f0f914fea)
- fix(antigravity): convert OpenAI chat tool image_url data URLs to functionResponse parts (9bc279ef4)
- fix(openai): expose terminal Antigravity 403 TOS_VIOLATION frames on responses websocket (7d3e9b880)
- feat(plugin): allow executors to report upstream-metered usage (bc842e5ef)
- feat(copilot): persist Fusion continuations to Home KV (97135176d)
- fix(copilot): rebuild function_call item ids from call_id (39c7e9f3e)
- fix(copilot): hold response terminals until bindings published (c67be0cac)
- Merge pull request #8841 from router-for-me/copilot (6f32924de)
- fix(openai): reconcile nested error.headers retry-after on responses websocket (187dc5e6f)
- fix(management): include discovered Antigravity models in v8 model definitions (925a45fef)


#### What's Changed
* feat(copilot): persist Fusion continuations to Home KV by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/8841

---

### 8.1.15 (2026-12-04)

#### Changelog

- fix(handlers,pluginhost,auth): reconcile post-terminal SSE/WS delivery for plugin streams (36a31363c)
- fix(openai,pluginhost,helps): harden WS disconnect race, error-chunk delivery release, and terminal scan (684bf158f)
- fix(auth): buffer fragmented terminal SSE lines across stream chunks (8d9ee55a2)
- fix(auth): reconcile delivered incomplete terminal results on early cancel (fc32eca27)
- feat(copilot): add grok responses tool translation (bef4e229e)
- Merge pull request #8791 from router-for-me/copilot (4288ebb7c)
- fix(claude): derive per-credential UUIDv4 session IDs for cloaked requests (901b3aa6c)
- fix(auth): pin bound Antigravity requests to committed credential and preserve upstream errors (9476af88c)
- fix(claude): preserve caller 5m cache TTL and support cloak.cache-ttl (bb282dba5)
- fix(claude): label proxy cooldown countdown as retry after (a5b377eea)
- fix(auth): preserve manager-owned runtime state across PersistMetadataEntry saves (fb522bb3e)
- fix(auth): normalize Antigravity scope sets and allow same-account metadata backfill (bae1224e0)
- fix(cache): slide standalone Antigravity signature ownership TTL on owner hits (43f079254)
- fix(auth): read live Antigravity model state after same-credential OAuth refresh (517e94e59)
- Merge pull request #8733 from sususu98/fix/plugin-stream-post-terminal-delivery (c671ec6b4)
- fix(signature): require object checks for Gemini tool call and response parts (615ba030f)
- fix(executor): require object checks for functionResponse and function_response in pendingModelContentIndex (3de9698ca)
- fix(antigravity): handle snake_case signatures and null tool fields in reasoning replay (a3e65a5c1)
- fix(antigravity): scan all candidate finish reasons and exclude unspecified values from stream terminal detection (7f09ac5ed)
- fix(executor): harden antigravity continuation candidate validation and fallback merge (27e3c8370)
- fix(antigravity): require array check before falling back in summary extraction (e296df896)
- fix(antigravity): normalize non-object generationConfig before merging alias fields (eec53e0bc)
- fix(antigravity): handle non-terminal placeholder finish reasons and null continuation fields (aa1decff9)
- fix(antigravity): require object checks for media and system instruction fields (6417389cb)
- fix(translator): require object checks in Gemini function part helpers (f46cc8fd2)
- fix(translator): compare roles case-insensitively and require object functionResponse in turn splitting (0e81cba10)
- fix(translator): validate Antigravity payload fields and snake_case aliases (dcd2a50b1)
- fix(antigravity): require object checks in inline data and function response helpers (25c0e34ab)
- fix(translator): preserve responseJsonSchema when responseSchema is null (fa2973511)
- fix(translator): require object functionResponse and case-insensitive model roles in Gemini backfill (74087102b)
- fix(management): write source auth file disabled updates atomically (883470523)
- fix(antigravity): merge adjacent user turns after dropping emptied Claude model turns (ee2d75d3d)
- fix(thinking): support numeric ProtoJSON thinkingLevel enum values in Gemini extraction (34be002e5)
- fix(helps): release TransportCache mutex before calling build in Get (cc4501058)
- fix(management): restore overwritten plugin auth records atomically (92eac95a2)
- fix(handlers): return cancellation error before first stream chunk in model execution (06c1534ac)
- fix(auth): honor credential_quota in model projections over short non-quota errors (de7e84f79)
- fix(registry): add per-attempt timeout and proxy-url support to catalog fetches (63b80cfd7)
- fix(antigravity): honor caller cancellation in credential singleflight waiters (a7422fcd1)
- fix(antigravity): inspect flat details and camelCase quota metadata, and extract numeric pa_id (78cb8cb4d)
- fix(signature): require array checks in geminiContents to prevent non-array shadowing (ddf214c57)
- fix(antigravity): scan multi-element streaming RPC arrays for error objects (0b5e85c4f)
- fix(auth): allow persisted catalog fallback when local KV snapshot mismatches (4f4c120da)
- fix(openai): wait for active data writes before terminal websocket close (e740a337a)
- fix(codex): reconcile overload retry-after and websocket failover (df35c451a)
- fix(antigravity): recognize contact-support TOS violation ErrorInfo reasons on HTTP 403 (720de54a1)


#### What's Changed
* feat(copilot): add grok responses tool translation by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/8791
* fix(handlers,pluginhost,auth): reconcile post-terminal SSE/WS delivery for plugin streams by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/8733

#### PANEL_VERSION (seakee/CPA-Manager-Plus v1.14.11)
#### CPA Manager Plus v1.14.11

> [English →](https://github.com/seakee/CPA-Manager-Plus/blob/v1.14.11/docs/release-notes/v1.14.11-en.md)

<!-- cpamp-update
{
  "summary": {
    "zh": "修复 Codex 重置卡选择及冷却恢复、凭证刷新与编辑、OpenAI 连通性测试、Fast 计费与每日监控统计，以及 Grok HTTP 426 兼容问题，并更新安全依赖。",
    "en": "Fixes Codex reset-credit selection and cooldown recovery, credential refresh and editing, OpenAI connectivity tests, Fast billing and daily monitoring rollups, Grok HTTP 426 compatibility, and vulnerable dependencies."
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": null,
    "upgrade_guide_url": "https://github.com/seakee/CPA-Manager-Plus/releases/tag/v1.14.11"
  },
  "compatibility": {
    "minimum_cpa_version": "v7.3.4"
  }
}
-->

#### Overview

v1.14.11 是 1.x 稳定维护版本，重点修复凭证、Codex 配额与计费、上游连通性和用量统计问题，并补齐安全依赖更新。不包含 v2 架构改造。

#### Fixes

### 凭证与配额

- **Codex 重置卡（#1258）**：消费前要求明确指定重置卡 ID，避免未指定时由上游随机选择；增加跨标签页并发保护及消费后的状态核对。
- **Codex 冷却状态（#1253）**：修复手动刷新配额时残留的冷却状态，完善冷却恢复、身份校验与状态同步，避免将过期状态误用于其他凭证。
- **凭证后台刷新（#1261）**：在被动刷新时重新校验凭证状态，减少状态不一致。
- **行内编辑（#1262）**：修复凭证行内编辑过程中输入焦点丢失的问题。

### 提供商兼容性与巡检

- **OpenAI 连通性测试（#1263）**：支持使用 `max_completion_tokens` 的模型，改善提供商连接测试兼容性。
- **xAI / Grok（#1267）**：将相关请求的 Grok 客户端版本更新至 1.0.46，并补充 HTTP 426 诊断，覆盖配额查询及巡检相关路径。上游若再次调整客户端版本要求，仍可能需要后续维护。

### 用量与计费

- **Codex Fast 计费（#1264）**：优先依据 CPA 提供的 `effective_service_tier` 识别实际服务等级，修正 Fast 计费判定。
- **每日监控聚合（#1265）**：按成功与失败状态分别聚合每日监控数据，修复不同结果被混合统计的问题。以上修复不承诺自动重算全部历史数据。

### 安全与维护

- **依赖安全（#1171、#1196、#1257）**：更新 npm 依赖及 Go 工具链至 1.26.11，处理已知安全告警。
- **项目维护（#1170、#1190、#1211）**：补充私密漏洞报告政策，迁移文档站并保留旧文档地址跳转，更新 README。

#### Upgrade Notes

- 从 v1.14.10 按原 1.x 更新方式升级并重启即可，无需迁移数据库、重建凭证或转换配置格式。建议升级前备份。
- 完整 Muse / Meta 功能的 CPA 最低兼容基线保持 **v7.3.4+**；特定上游能力仍取决于所用 CPA 版本。
- 本版本继续使用 1.x 稳定发布通道及既有镜像 `seakee/cpa-manager-plus`。v2 Beta 使用独立发布通道，不会通过此次更新自动迁移。
- 正式发布以当前候选版本 CI、Release Dry Run 和正式发布工作流的结果为准。
- 新文档站：[CPAMP 文档](https://cpamp-docs.seakee.dev/)。

#### 社区原始实现与问题反馈

感谢以下原始实现作者，相关修复已由后续 PR 合入：

- [@vangee0528](https://github.com/vangee0528) — 凭证行内编辑焦点修复的原始实现（#1225，合入 #1262）。
- [@17600120049](https://github.com/17600120049) — OpenAI 连通性测试参数兼容的原始实现（#1107，合入 #1263）。
- [@Gaoshou101](https://github.com/Gaoshou101) — Codex Fast 计费修复的原始实现（#1150，合入 #1264）。
- [@softwind68](https://github.com/softwind68) — 每日监控成功与失败状态聚合修复的原始实现（#1124，合入 #1265）。

同时感谢 [@qaz6750](https://github.com/qaz6750)（#697）、[@Progress-infinitely](https://github.com/Progress-infinitely)（#1100）、[@jishux2](https://github.com/jishux2)（#1148）提出需求及报告问题，以及所有参与测试、反馈和改进 1.x 的社区用户。

#### Acknowledgements

- [@Shallow-dusty](https://github.com/Shallow-dusty) — Codex 冷却状态恢复与同步（#1253）。

---

### 8.1.13 (2026-12-03)

#### Changelog

- fix(codex): use a modern token estimate for gpt-6 models (fff7817b)
- fix(antigravity): scope license probes to the selected catalog route (4c66c37e)
- fix(kimi): handle expanded SSE terminal frames correctly (e4188d4d)
- fix(translator): keep JSON string tool outputs as text in Responses to Chat conversion (7e251896)
- fix(antigravity): restore failover and credits fallback on 402 and quota 429 (a5e27d3b)
- fix(claude): complete first-party headers, betas, and billing turn fields (704d76b3)
- Fix Antigravity OAuth refresh failure persistence and zero-backoff retry loop (79299573)
- fix(antigravity): update AICode caches on fetchQuotaStatus auth, scope, and location refusals (90a1b2f7)
- fix(antigravity): preserve zero-output EOF detection when early stream usage is enabled (8a913832)
- fix(antigravity): skip cooled and tried accounts during lazy catalog discovery (ecf210ae)
- fix(antigravity): match claude-fable-* models for structured output conversion (c016622a)
- fix(auth): admit non-forced 503 capacity cooldowns for switched Antigravity variants (cefb5a66)
- fix(antigravity): support native continuation passthrough and replay handoff in executeClaudeNonStream (8999634a)
- fix(translator): ensure Interactions functionResponse payloads are valid JSON objects (e70e4442)
- fix(antigravity): preserve valid non-paid credit types in aicode framing (0abfcc5f)
- feat(models): propagate Decisions model capabilities (40e57c5e)
- feat(decisions): route requests by model capability (ef723ed2)
- feat(home): negotiate Decisions dispatch support (d0706c2f)
- feat(models): advertise Decisions support to Pi (20b2dc35)
- Merge pull request #8709 from router-for-me/decisions (28d3f2af)
- fix(openai): normalize non-string error.code in responses websocket error frames (63ae1fdc)
- fix(auth): preserve active cooldowns in execution-time auth refresh (5d20d810)
- fix(auth): preserve active credential cooldowns and clone merged model states (609c7e80)
- fix(auth): persist OAuth scope and omit free-tier paid_tier in BuildAntigravityAuthWithTier (37bb1f91)
- fix(antigravity): honor snake_case retry_delay and quota_reset_delay in retry helpers (251c401d)
- fix(antigravity): parse status-aware TOS_VIOLATION envelopes on HTTP 403 (5cbb1255)
- fix(antigravity): treat transient HTTP 429 probe rate limits as transient errors (c85d7f31)
- fix(antigravity): refresh AICode token and retry on 401 from FetchAICodeLicenses (b71cba5b)
- fix(antigravity): remove snake_case tool_config when disabling compaction tools (7b852ae1)
- fix(antigravity): strip outer contents and continuation token fields on compact continuation payloads (0ba62cda)
- fix(antigravity): normalize thinkingLevel on all v1internal routes (07dea1d0)
- fix(antigravity): preserve SuppressedInitialPaidCredits across continuation leg 2+ requests (e6a2d559)
- fix(antigravity): retry pre-first-byte in-band 401 SSE frames after token refresh (0a9e8414)
- fix(antigravity): add HTTP 401 refresh retry and error annotation in CountTokens (2609fdf2)


#### What's Changed
* feat(decisions)!: route and advertise support by model capability by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/8709

---

### 8.1.11 (2026-12-02)

#### Changelog

- feat(copilot): add debug logging for plan lookups (522f29be)
- feat(pluginhost): add debug log for static plugin selection (0da49b77)
- Merge pull request #8643 from router-for-me/log (61b06323)
- fix(antigravity): preserve tool parity and read-only reasoning replay on compaction turns (4ddebdd4)
- fix(antigravity): scrub unverified thought signatures and add configurable thought-signature-ttl (26f5bf0f)
- feat(claude): support configurable cloak entrypoint and system-prompt prefix (63eb891f)
- feat(routing): support per-model session-affinity-rebind-on-models (e4c08be1)
- feat(copilot): support non-streaming Decisions requests (309a4a38)
- test(copilot): align decisions fixtures with upstream (c79b3ece)
- refactor(copilot): simplify decisions route confirmation (52532d8f)


#### What's Changed
* feat(logging): add debug logs for Copilot plans and static plugins by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/8643

---

### 8.1.10 (2026-12-01)

#### Changelog

- fix(openai): recognize codex client headers for responses terminal events (e427d6be)
- fix(management): apply per-credential model aliases immediately on field patch (4fba8f1a)
- feat(management): add v8 endpoint to release session affinity bindings (73bd198b)
- test(claude): isolate stream usage capture plugins by auth ID (6ec39992)
- feat(gemini): add allow-vertex-signatures option for Vertex-backed relays (fcf3cfc2)
- fix(codex): preserve pre-send classification for definite file claim failures (dee47b32)
- fix(codex): restore assistant message phases when replaying Claude text history (3d444a02)
- Align Antigravity protocol validation and session ownership (d41b2b83)
- test(antigravity): align unit tests with updated Antigravity validation and session ownership (1d2fcdb6)
- fix(session,auth): preserve LCP session lineage on retryable failure and stabilize compaction IDs (4d5d054b)
- fix(claude): stream tool call arguments incrementally in OpenAI chat completions (6101a906)
- fix(pluginhost): propagate cancellation during model stream bootstrap (5a7bc062)

---

### 8.1.8 (2026-11-28)

#### Changelog

- test(auth): run session cache TTL refresh checks on virtual time (e1e87409)
- fix(registry): isolate empty model header overrides (402d4586)
- fix(codex): fail over in-stream billing quota errors during bootstrap buffering (b2e33162)
- fix(auth): reconcile disabled-era and orphaned unavailable flags (42b13fff)
- fix(translator): group and align split Gemini functionResponse turns (13e06420)
- Merge pull request #5689 from cookerpapa/test/session-cache-virtual-time (e3795562)
- Merge pull request #5698 from cookerpapa/fix/model-header-snapshot (91619936)
- fix(util): strip empty, whitespace-only, and null enum values in Gemini schema cleaners (#8571) (54ed2ba2)
- fix(auth): write auth files atomically via temp file, sync, and rename (6021aba9)
- feat(pluginhost,auth): propagate request cancellation to scheduler.pick plugins (7b4b3503)
- test(cliproxy): unregister snapshot test auths from global model registry (1cf870b4)
- fix(auth,cliproxy): wait for in-flight auto-refresh saves during shutdown (32c0c459)
- fix(gemini): emit Google RPC APIError JSON for post-commit SSE stream errors (249ea68d)
- perf(antigravity): reduce allocations when normalizing Gemini tool responses (66f3ad17)
- fix(auth): release active credential_quota cooldown on completed operator verify (37caab7d)
- fix(cliproxy): validate absent auth file snapshots under mutation lock (ee8b3f0c)
- fix(watcher): keep watching config.yaml across atomic rename replacements (dbe641f2)


#### What's Changed
* test(auth): use virtual time for session cache TTL refresh by @cookerpapa in https://github.com/router-for-me/CLIProxyAPI/pull/5689
* fix(registry): isolate empty model header overrides by @cookerpapa in https://github.com/router-for-me/CLIProxyAPI/pull/5698

---

### 8.1.7 (2026-11-27)

#### Changelog

- test(pluginhost): align unix plugin reload test with fresh-image contract (830b9cac)
- fix(gemini): place merged follow-up user parts before function responses (7fa52365)
- fix(pluginhost): preserve scheduler routing across reconfigure, hot reload, and dir errors (47f18e4d)

---

### 8.1.4 (2026-11-25)

#### Changelog

- feat(devin): add new model entries to the registry (e6eee6b6)
- fix(registry): remove obsolete GPT-6.1 Terra model entry (5b857ecc)
- fix(antigravity): update Hub fallback and changelist map to 2.35.1 (2d50f315)
- fix(thinking): detach extracted usage effort labels from JSON buffers (8ba2b683)
- Fix cross-platform tests and Git worktree handling (bc74887a)
- Merge pull request #8067 from router-for-me/test (7aa827fd)
- feat(home): delegate Home dispatch to plugin executors (ad2edae0)
- fix(home): report antigravity project discovery failures (27e7618d)
- fix(pluginhost): gate home executor dispatch on lifecycle state (4c8df6d7)
- Merge pull request #8119 from router-for-me/home (b47cd8e8)
- fix(codex): track streamed message text deltas per output item in Chat Completions translator (7ec25aaa)
- fix(translator): preserve first-chunk OpenAI payload alongside delta.role in Gemini stream (f1193155)
- fix(translator): preserve non-empty message content alongside tool calls in Interactions non-stream response (b35143f5)
- fix(translator): omit premature finishReason on Claude tool_use block stop for Gemini streams (5ec384c6)
- fix(translator): close active block before thinking or text transitions in Antigravity Claude stream (28d175c4)
- fix(translator): construct interactions snake/camel JSON key conversions bottom-up (15ce5470)
- fix(executor): fix Vertex Imagen panic, Meta response.done, and Antigravity tests (db276e8b)
- fix(translator): ignore null usage on empty-choices chunks in OpenAI to Gemini responses (32a42455)
- fix(translator): omit premature finishReason and validate functionCall args in Codex to Gemini responses (60035f91)
- fix(translator): validate OpenAI tool call arguments before setting Gemini functionCall.args (f7137853)
- fix(translator): preserve signature on thinking and tool_use blocks in Claude to Interactions requests (4a7f6142)
- fix(translator): preserve thought summary and thoughtSignature in Gemini Interactions translation (8a7195b6)
- fix(translator): validate Antigravity Claude reasoning signatures per part (e1c37c02)
- fix(translator): resolve shortMap tool_choice, snake_case fields, args, and null thinkingBudget (aa1389a3)
- fix(translator): ensure Interactions functionCall args are valid JSON objects (2dc57b5e)
- fix(config): support request-scoped-errors for vertex-api-key (30a7c3bd)
- fix(translator): flush signed thinking blocks before appending subsequent thought parts (1b5196ae)
- fix(translator): preserve thought signatures, usage, and SSE frames in Interactions to Claude responses (c29742df)
- fix(translator): guard null finishReason and non-object tool args in Gemini OpenAI responses (f5524379)
- fix(translator): handle Antigravity Interactions streaming media, function call IDs, and args (6db5e941)
- fix(translator): map interactions finish reasons and include thought tokens in Gemini totalTokenCount (10489887)
- fix(antigravity): emit empty delta for parameterless tools and trim whitespace object args (36c17654)
- fix(antigravity): skip empty parts and validate base64 inlineData in Claude requests (4771e69c)
- fix(antigravity): validate OpenAI tool call arguments as JSON objects (c975104f)
- fix(gemini): merge streaming continuation tool args and suppress empty input deltas (af624626)
- fix(gemini): allow null tool_choice for Responses web search (3b1387ad)
- fix(gemini): normalize null tool arguments and request echoes in responses translator (aa9eaeb3)
- fix(translator): guard null Gemini generation fields and support snake_case in Claude requests (0c668192)
- fix(openai): guard null gemini generation config, non-object args, and snake_case fields (dbd6729b)
- fix(antigravity): preserve thought_signature canonicalization and snake_case paths in gemini translator (37f003c5)
- fix(gemini): guard optional fields and object tool search arguments in responses translator (a66e0105)
- fix(translator): guard null fields, tool_choice none, and thinking overrides in Claude to Interactions requests (15dd5c99)
- fix(translator): handle null tool_choice, object tool_choice, and stop sequences for openai->antigravity/gemini (c8419674)
- fix(translator): normalize interactions system_instruction and clear conflicting antigravity thinking fields (b6ef56df)
- fix(auth): defer OAuth token refresh during Windows Modern Standby wakes (38fe9295)


#### What's Changed
* Improve cross-platform tests and Git worktree handling by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/8067
* feat(home): delegate Home dispatch to plugin executors by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/8119

---

### 8.1.2 (2026-11-23)

#### Changelog

- fix(copilot): flatten cross-protocol assistant text and record upstream API logs (f911b453)
- fix(copilot): flatten native assistant text history (9abeef8c)
- Merge pull request #7926 from router-for-me/copilot (657ffc19)
- feat(antigravity): align and minify upstream model requests (b8e3bc66)
- chore(deps): upgrade moego to v0.1.0-alpha.5 in plugin examples (0027b8cf)
- fix(auth): honor credential lockouts in credits fallback (8860264b)
- fix(auth): retry antigravity credits after unauthorized (8e0641c9)
- fix(antigravity): exclude cached tokens from non-stream Claude input (590284bd)
- fix(antigravity): preserve signed tool continuations (3a353935)
- fix(antigravity): preserve user parts beside tool responses (ae88b00c)
- fix(openai): preserve antigravity tool call continuations (4df055de)
- fix(antigravity): merge tool response follow-up turns (9ac1cd7d)
- fix(antigravity): re-clamp Claude thinking budget after output cap (16bcf5a0)
- fix(antigravity): preserve non-stream filter errors across terminal frames (c2dcf748)
- fix(antigravity): preserve grounding metadata across stream aggregation (d0da9a9a)
- fix(antigravity): surface in-band count token errors (4087007c)
- fix(antigravity): strip unsupported schema keywords (65ba7863)
- fix(antigravity): preserve stream filter errors across terminal frames (5ddbfbaf)
- feat(antigravity): route grouped models by requested thinking level (2f86992c)
- feat(docs): add 10dian-API information to README files in English, Chinese, and Japanese (0d251842)
- test(thinking): cover max effort and conversion clamping (114ae68b)
- fix(thinking): correct budget to max level conversion (a308c55b)
- refactor(devin): use canonical thinking clamping (a516bf3b)
- fix(thinking): clamp budgets to levels for OpenAI models (f110136a)
- fix(thinking): normalize antigravity thinking config aliases (84856805)
- fix(antigravity): propagate responses translation errors (fc118713)
- fix(util): handle uppercase object schema placeholders (be39c4d5)
- fix(auth): preserve terminal tos violation state (14cc6ad1)
- fix(claude): preserve uncited web search text (1b730a1d)
- fix(antigravity): preserve models for unknown catalogs (bfed6e89)
- fix(antigravity): preserve parameterless Claude tool calls (bb8be964)
- fix(antigravity): wait for non-empty Claude finish reason (7e2b6323)
- fix(interactions): merge multipart antigravity user turns (0e981b9f)
- fix(antigravity): emit valid empty tool arguments (28a00389)
- fix(antigravity): preserve signatures on empty function calls (f663935d)
- fix(gemini): prevent premature Claude stream termination (5ece0cde)
- fix(translator): preserve Claude max token finish reason (5621004e)
- fix(gemini): preserve parameterless Claude tool calls (2b7af40e)
- fix(antigravity): validate compaction summaries (dc2455d9)
- fix(gemini): default omitted tool arguments to empty object (dd866f6c)
- fix(thinking): disable invalid Claude budgets (75d03aea)
- fix(auth): preserve stream bootstrap attempt identity (f5ef0c0f)
- fix(codex): default missing Claude tool input arguments (d2b7dbbd)
- fix(auth): preserve parent affinity after fork failure (ee5225e1)
- fix(antigravity): honor retry hints on capacity errors (ae3d80f7)
- fix(antigravity): normalize assistant image data URLs (3307446a)
- fix(antigravity): preserve mixed native tools in chat requests (d3d2817d)
- fix(gemini): suppress pending filter frames on stream errors (aeed9715)
- fix(antigravity): isolate connection pools after credential replacement (bffe6e7e)
- fix(vertex): normalize Imagen predict protocol (e049c336)
- fix(antigravity): isolate signature cache by credential (85225381)


#### What's Changed
* fix(copilot): flatten native assistant text history by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/7926

---

### 8.1.1 (2026-11-22)

#### Changelog

- fix(util): guard const, enum, and additionalProperties schema passes with isPropertyDefinition (cad3ae5d)
- fix(util): normalize tuple and non-object array items for native Gemini schemas (c9e6e2e3)
- fix(xai): evict ephemeral and 24h idle websocket ID states (679166b8)
- fix(antigravity): honor per-auth user_agent on probes, fence model publication, and omit empty project (753bfa19)
- fix(antigravity): preserve NONE tool calling mode for Claude models (e0cc1cf8)
- fix(antigravity): enforce short cooldowns, 429 bookkeeping, and schema sanitization in CountTokens (94b164bf)
- fix(registry): include copilot in static model lookup (cbfc90ad)
- feat(management): add copilot oauth support to v8 api (feadc90b)
- fix(translator): preserve cache_control on Responses tool outputs for Claude (8cab158f)
- fix(pluginhost): fall through to next scheduler plugin when PickAuth declines (254d0c2c)
- fix(antigravity): guard credits refresh and project discovery on config and disabled auth (d2086b4c)
- fix(management): fail Antigravity OAuth session when project ID discovery fails (d214f881)
- fix(thinking/antigravity): avoid recreating orphan includeThoughts after stripping invalid Claude budget (b2151d64)
- fix(antigravity): default omitted minimumCreditAmountForUsage to zero when parsing credits (737ba4c6)
- fix(claude): preserve adjacent same-response thinking blocks in openai responses translation (c71aa824)
- fix(antigravity): set X-Goog-User-Project header on Cloud Code PA requests (acf238f6)
- fix(antigravity): scope incoming request.sessionId per credential and subagent (14e12fb5)
- fix(codex): preserve requested Responses include values by upstream backend (7f22743a)
- fix(devin): preserve Gemini bare-Tink thought signatures on Responses replay (28b281d5)
- fix(antigravity): isolate reasoning replay keys using canonical and body session identities (3988a389)
- fix(antigravity): emit uppercase thinkingLevel enum names (127c50bc)
- fix(auth): populate canonical session metadata on Antigravity credits execute (dd0d80c8)
- fix(session): isolate subagent identities for header-based sessions (f9ac9ffc)
- fix(antigravity): use signed int64 session IDs matching Hub format (55e5a7ea)
- Revert "fix(antigravity): set X-Goog-User-Project header on Cloud Code PA requests" (ca43428b)
- fix(antigravity): populate request.model and strip request.stream in CountTokens (fb989e5f)
- fix(antigravity): detach caller cancellation when committing reasoning replay state (327b4c61)
- fix(antigravity): handle non-stream in-band errors and evict idle transports on 403/401 (ec25cc83)
- feat(registry): unify copilot and devin published routes (f89d408e)
- fix(antigravity): canonicalize multimodal media field names (08098d24)
- fix(antigravity): isolate native search from chat tools (28134004)
- Merge pull request #7900 from router-for-me/registry (c6f1d626)
- fix(antigravity): defer non-stream reasoning replay commit until after translation error checks (555bdb4b)
- fix(antigravity): isolate credits state by credential (16bf182f)
- feat(registry): add Gemini 4 Neon model definition (8a8c2343)
- chore(deps): update Go modules and upgrade moego to v0.1.0-alpha.5 (6eb8554f)


#### What's Changed
* feat(registry): unify copilot and devin published routes by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/7900

---

### 8.1.0-build.2 (2026-11-22)

rootfs 维护
- fix(cliproxyapi): auto-generate api key to prevent safe-mode block and redirect ingress to panel

---

### 8.1.0-build.1 (2026-11-22)

Dockerfile + rootfs 维护
- feat(cliproxyapi): add lightweight haproxy ingress support while preserving direct native ports

---

### 8.1.0 (2026-11-21)

#### Changelog

- feat(copilot): add GitHub Copilot provider support (7ae771fc)
- feat(copilot): support OAuth model aliases and exact route-aware selection (5dff8b67)
- fix(codex): sync temp file before close and rename in WriteJSONFileAtomic (6d703fdf)
- refactor(auth): rename applyRequestAfterAuthInterceptor (5ab97c6d)
- fix(auth): treat zero-payload streams before EOF as empty_stream (ab971876)
- fix(copilot): return gemini format for count tokens (b824c052)
- fix(auth): preserve interceptor session clearing and metadata isolation (0147c80f)
- fix(copilot): translate copilot streaming responses (9792ac28)
- fix(copilot): use execution mode for claude stream translation (20211183)
- fix(auth): clone per-attempt opts.Metadata from immutable base metadata (8f115808)
- fix(auth): align VerifyInference with per-auth transport, auth prep, and cancellation (8906442b)
- fix(auth): inspect response.candidates and additional Gemini failure finishReasons in completion flags (2c8b32fd)
- fix(auth): clear stream rewriter before emitting flushed tail in wrapStreamResult (cdd6ae6d)
- fix(auth): close canceled streams during upstream stalls (4aca8df3)
- fix(auth): use syncPreferredUpstreamError in stream failover paths (b4247e19)
- fix(auth): preserve stream headers and honor terminal request stops (df6c8ccb)
- fix(auth): delete existing keys case-insensitively before applying updates in mergeRequestHeaders (486624c7)
- fix(auth): cancel abandoned stream attempts before draining (538f9611)
- fix(antigravity): publish unavailable credits hint when no GOOGLE_ONE_AI entry matches (8e5a98e8)
- fix(antigravity): mark TOS pause 503 error as request-scoped (81018ba4)
- fix(antigravity): harden SSE JSON reassembly and mid-stream error bookkeeping (892fc486)
- fix(antigravity): preserve project discovery error classification (204be8b9)
- fix(antigravity): persist execution-time token refreshes and preserve refresh context values (cdbda2f2)
- feat(copilot)!: add preset-based in-memory catalog (d059cf28)
- fix(auth): preserve disabled unavailability and skip inference verification on late success (29de31a8)
- fix(antigravity): preserve thoughtSignature on text parts and empty-text carriers (9176cb22)
- fix(auth): preserve disabled and terminal 401 states during model reconciliation (35afdf07)
- fix(antigravity): filter ineligible credentials and resolve aliases in credits fallback (e0a1e93d)
- fix(antigravity): honor explicit lower and zero max-idle-conns-per-host pool limits (80fb55d8)
- fix(antigravity): scan all user parts for session ID and match models case-insensitively (18a03e40)
- fix(antigravity): bound auth response reads, preserve error details, and make onboarding sleep ctx-aware (91ccf284)
- fix(auth): check active plugin scheduler in affinity lookup and normalize mixed legacy provider keys (221d5e08)
- fix(translator): correct antigravity gemini stream output (a3e75421)
- fix(claude): preserve native haiku helpers on custom base URLs (7a5dee52)
- fix(devin): preserve gpt reasoning across responses tool calls (cb5f62f7)
- fix(antigravity): update Hub fallback and changelist map to 2.34.0 (093c7efa)
- feat(copilot): support Home-dispatched Copilot execution (1ef770d9)
- fix(antigravity): apply Host, custom auth headers, and TOS_VIOLATION handling in credits query (acb56c6c)
- fix(antigravity): persist capability hints freshness metadata and initialize cache expiry on seed (533edd38)
- fix(proxyutil): honor context cancellation on SOCKS5 HTTP transports (cec8a7f3)
- fix(antigravity): skip model capability probes for unauthenticated credentials (f48975b4)
- fix(antigravity): scope 403 validation and 401 inference errors to credential (d3e4db8b)
- fix(antigravity): match claude 5.5 low, medium, and max effort variants for structured output (c813f779)
- fix(antigravity): wire version updater into service lifecycle and honor proxy config (4ea1527c)
- fix(antigravity): enforce tos-pause-window, Host, and custom auth headers in HttpRequest (d88d8dcb)
- fix(antigravity): honor HTTP Retry-After header fallback on 429 responses (84b838e1)
- feat(management): persist server identity and expose it to authenticated clients (69607634)

---

### 8.0.80 (2026-11-20)

#### Changelog

- fix(auth): honor stop rules and retry limits in antigravity credits fallback (a35e8be3)
- fix(claude): strip foreign advisor blocks after credential rebind (91a3f455)
- feat(plugin): support credential-scoped after-auth request termination (5bfae629)
- fix(codex): synthesize baseline model from visible API-supported template and deflake wstunnel auth test (5f7c0553)
- chore(examples): update moego dependency to v0.1.0-alpha.4 (f19d4a6f)
- fix(antigravity): align OAuth token refresh transport and User-Agent (0861f9e1)
- fix(antigravity): bound post-refresh credits warm to prevent goroutine leak and refresh deadlock (99a1c1ca)
- fix(antigravity): separate 403 probe backoff from token rotation and skip disabled auths (f8e297aa)
- feat(antigravity): scope synthesized request.sessionId per credential (3a24d03c)
- fix(gemini): cap Gemini 4 max completion tokens at 65536 (c1040cc0)
- fix(executor): ignore Claude Code attribution block in reasoning replay lane (bba22ed9)
- fix(api): decode gzip request bodies and honor Content-Encoding on Claude routes (6e7a1b29)
- fix(auth): stop credential loop on cancellation during auth preparation and Home execution (dfdb3ba4)
- fix(auth): enforce consistent cancellation and Retry-After cooldown handling (3ad507bf)
- fix(auth): preserve streamResult.Headers on invalid-request bootstrap errors and avoid double-wrapping streamBootstrapError (d52047a6)
- fix(auth): classify anthropic stop_reason consistently for message and message_delta payloads (3a0d3023)
- fix(auth): end home selection on empty stream and drain upstream chunks on cancel (9be2d5f1)
- fix(auth): align executeHome and executeHomeOnce with execution-path parity (84e0cd9b)
- fix(auth): clone metadata before interceptor session updates and publish refreshed auth on 401 retry (2dbad4dd)
- fix(meta): synthesize unstreamed Responses messages and translate refusal parts (ca459712)
- fix(meta): tighten Responses output synthesis tracking and refusal fallbacks (e442c32d)
- test(meta): add regression coverage for incomplete synthesis and refusal fallbacks (2e940ba1)
- fix(auth): honor request-scoped-errors, Retry-After, and credential scope on PrepareRequestAuth failure (2f57a5a6)
- fix(auth): serialize request auth preparation with refresh locks and abort unregistered credentials (0a34244e)
- fix(auth): scope stream bootstrap retry-after annotation to the same upstream attempt (d4f6edb1)
- fix(auth): publish selected auth metadata only after executable model check (0399de38)
- fix(auth): capture per-attempt access token on streaming failure results (f5c5681a)

---

### 8.0.79 (2026-11-19)

#### Changelog

- fix(antigravity): update Hub changelists to 2.33.0 and pin unmapped versions (f2b00303)
- feat(home): enable home-backed codex continuity (edab7750)
- Merge pull request #7693 from router-for-me/home (eff9e4c3)
- fix(antigravity): enforce HTTP/1.1 without ALPN in model probe (d0c90bb5)
- fix(codex): strip uniqueItems keyword from tool parameter schemas (6faa8d20)


#### What's Changed
* feat(home): enable home-backed codex continuity by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/7693

---

### 8.0.78 (2026-11-19)

#### Changelog

- fix(claude): defer OAuth token refresh during macOS maintenance wakes (5002fe72)
- fix(translator): preserve non-string type schemas when converting Gemini tools to Claude (9b4f3f30)
- fix(translator): preserve complete interactions calls in gemini streams (65864c04)
- fix(translator): reassemble streamed interactions function arguments (9d60b36f)
- fix(pluginhost): move reload test constructors out of cgo preamble (76bae1fe)
- fix(config): emit v8 migration warnings only when persisted (61a4c5d0)
- feat(claude): make OAuth org:create_api_key scope configurable (d0ee9ca7)
- feat(plugin): add explicit Kind field to ResponseInterceptRequest (bd2e0a98)
- fix(codex): convert Interactions system instructions to developer messages (56ab1549)
- feat(models): add Gemini 4 Neon XHigh model registry entry (88ef67a1)
- feat(codex): manage session instructions across requests (db7f177d)

---

### 8.0.77-build.1 (2026-11-18)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 8.0.77 (2026-11-18)

#### Changelog

- feat(payload): add regex support to payload replace rules (cc1d5d78)
- feat(payload): extend replace to system and developer roles (25501b6b)
- fix(logging): separate local errors from upstream responses (1c0ec3ce)
- fix(translator): emit nested input_audio for OpenAI Chat to Codex (e3d19b24)
- test(meta): verify documented inline audio request contract (3b5de44b)
- Merge pull request #7626 from sususu98/fix/codex-input-audio-nested (4b028c84)
- Merge pull request #7625 from router-for-me/logging (593df327)
- fix(translator): infer PDF media types and handle tool output media in Responses translators (f08cb931)
- fix(translator): convert Claude text, content, and URL document blocks (e21cf8a5)
- fix(translator): extract PDF documents and media in Claude tool_result blocks (e1384430)
- feat(plugin): add optional executor usage attribution (687caf78)
- Merge pull request #7628 from sususu98/feat/plugin-executor-usage-attribution (193f04f7)
- fix(translator): relay Gemini tool result media across request translators (34d8fe0f)
- feat(pluginhost): expose cache write TTL token counts in usage.handle (f7b3ccdf)
- feat(payload): add path targets to payload replace rules (9f6672f5)
- Merge pull request #7624 from router-for-me/payload (51e60958)
- feat(codex): add GPT-6.2 models and update CLI version (a5e8f69e)


#### What's Changed
* fix(translator): preserve nested input_audio for Chat to Responses by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7626
* fix(logging): separate local errors from upstream responses by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/7625
* feat(plugin): add optional executor usage attribution by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7628
* feat(payload): add regex and system/developer targets to replace by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/7624

---

### 8.0.76 (2026-11-17)

#### Changelog

- fix(clienterror,openai): classify bio_policy and safety policy blocks as 400 request faults (1f76e479)
- fix(codex): preserve string errors and recognize untyped failures (20df0c25)
- fix(openai,codex): build stream errors via ojson.Doc and preserve SSE status (80e8350c)
- fix(codex,openai): preserve nested WS error headers and honor explicit SSE event types (5a373ede)
- fix(codex): preserve Retry-After headers on inferred WebSocket statuses (7dd360d9)
- fix(auth): treat Claude expired refresh token response as terminal (0bfb3d01)
- Merge pull request #7457 from sususu98/fix/bio-policy-request-fault (d11ff499)
- fix(codex): preserve nested Retry-After headers on overload errors (deacbf21)
- fix(executor): enforce payload rules as final barrier (b4410dd5)
- Merge pull request #7605 from router-for-me/payload (4ed882f1)
- feat(plugin): add bounded Codex scheduler continuity hook (7fcdfcfe)
- chore(deps): upgrade moego to v0.1.0-alpha.4 (240a0271)
- test(pluginhost): expect clamped 10s retry-after floor in rpc error test (72f7b6b8)
- fix(auth): return thread_not_found when pinned Claude Thread owner is unavailable (b1faf0bd)
- fix(auth): back off non-refreshing auths with past next check (7df56074)


#### What's Changed
* fix(clienterror,openai): classify bio_policy and safety policy blocks as 400 request faults by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7457
* fix(executor): enforce payload rules as final barrier by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/7605

---

### 8.0.75 (2026-11-16)

#### Changelog

- feat(payload): add user text replacement payload rules (f00a3d39)
- perf(executor): optimize payload user text replacement (5aa44948)
- fix(config): preserve empty payload replacements on save (ecae1a4f)
- Merge pull request #7599 from router-for-me/payload (c19787b2)


#### What's Changed
* feat(payload): add user text replacement payload rules by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/7599

---

### 8.0.74-build.1 (2026-11-16)

Dockerfile 维护
- feat(healthcheck,skills): 全量标准化 Healthcheck 规约体系与智能体部署时序推导引擎

---

### 8.0.74 (2026-11-16)

#### Changelog

- fix(openai): fail over pre-commit responses websocket create errors (a8c9c8a4)
- Merge pull request #7564 from aupilot/codex/add-hyphantria-readme (f7bbd32d)
- chore: replace standard regexp with moego regexp throughout the project (b4fdfdec)
- chore: replace standard JSON package with moego JSON throughout the project (508f8708)
- fix(translator): keep unsigned Gemini text chunks in one Claude text block (4a9effcb)
- fix(claude): strip thinking suffix from advisor tool model (8bdffcad)
- fix(openai): route duplex quota errors through replay guard after response.created (14144df5)


#### What's Changed
* docs: add Hyphantria to Who is with us by @aupilot in https://github.com/router-for-me/CLIProxyAPI/pull/7564

#### New Contributors
* @aupilot made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7564

---

### 8.0.73-build.1 (2026-11-16)

rootfs 维护
- fix(alist-tvbox): sanitize bashio config null returns and prevent httpd bind conflict

---

### 8.0.73 (2026-11-15)

#### Changelog

- feat(gemini): add Gemini 4 models to registry (a16da834)
- fix(thinking,registry): preserve native Gemini thinkingLevel and isolate provider lookups (3d1a0e0d)
- fix(management): preserve plugin credential identities in v8 upload and delete (95ebe39c)
- chore(examples): update moego dependencies to alpha.3 (6d8f872f)
- fix(gemini): honor 429 Retry-After and RetryInfo hints in cooldown (ed1c23f9)
- fix(translator): skip Gemini thinking draft images in OpenAI chat completions (6684f3b5)
- feat(sdk): wrap built-in executors via builder hook on every registration path (05a353cf)
- fix(gemini): surface inlineData images as image_generation_call in Responses translator (0f8c40e1)
- fix(executor): skip credential cooldown on Gemini zero-output 502 errors (7e82d0d1)
- fix(translator): map Claude json_schema format to output_config.format (43806c86)

---

### 8.0.72-build.1 (2026-11-15)

rootfs 维护
- refactor(addons): streamline runtime configuration, adopt zero-option TZ, and migrate to supervisor socket

---

### 8.0.72 (2026-11-14)

#### Changelog

- fix(antigravity): disable pool-wide TOS pause by default (e96d4c48)

---

### 8.0.70 (2026-11-14)

#### Changelog

- docs(readme): add VisionCoder provider listing to English, Chinese, and Japanese READMEs (1aaf56bc)
- feat(api): expose standalone in-flight request count on management API (b285660f)
- feat(sdk): keep caller-provided interceptor host and executor wrappers across config apply (6acfb76b)
- docs(readme): remove Modelflare sponsor listing from all READMEs (d6785c8d)
- fix(wstunnel): deflake close ordering, topology visibility, and backpressure tests (7cfa267b)
- feat(meta): relay Muse Code client endpoints under /muse-code (7fd90c7a)
- fix(pluginhost): keep OAuth plugin models credential-bound and catalog-safe (5b63e29a)
- fix(gemini/antigravity): fail zero-output abnormal terminations before HTTP 200 commit (cf07c78a)
- perf(management): cache verified management secret hashes for one hour (51b98e74)
- feat(management): expose registered plugin runtime priority on v8 plugin listing (7904efd7)
- fix(handlers): forward caller identity metadata to model-directory response interceptors (100f2de1)
- fix(auth): carry the pool cooldown reset on the terminal 429 (4da9f685)
- feat(antigravity): deactivate credentials on TOS_VIOLATION and add optional pool-wide protective pause (5a351d95)
- fix(management): honor target account proxy during SIWC bind (3b480776)
- fix(antigravity): fail signature-only zero-output streams without finishReason before HTTP 200 commit (f2efe2c4)
- feat(executor): add Go RE2 sensitive-patterns-replace support for Antigravity, Devin, and Claude (905e70c4)

---

### 8.0.69-build.1 (2026-11-13)

Dockerfile + rootfs 维护
- feat(s6): 全量引入 S6 原生 finish 退出钩子与熔断机制，修复 cliproxyapi 启动死循环

---

### 8.0.69 (2026-11-12)

#### Changelog

- feat(api): add opt-in server.shutdown-timeout for graceful request draining (73b86c7f)
- docs(readme): add OriginCoder provider listing to English and Japanese READMEs (f7ae8fee)

---

### 8.0.67 (2026-11-11)

#### Changelog

- fix(auth): preserve large weighted pool fairness and force cooldowns (9d7d012b)
- docs(README): add AICodeMirror sponsor banner to EN, CN, and JA readmes (8bba7a77)

---

### 8.0.66 (2026-11-11)

#### Changelog

- fix(auth): keep request retry rounds after scheduler plugin reject (ecebc713)
- fix(claude): make server-side fallback opt-in and surface serving models (fa11a573)

---

### 8.0.64 (2026-11-10)

#### Changelog

- docs(config): document X-Session-ID guidance for full-history compaction under session affinity (84534584)
- fix(thinking): recognize claude thinking.display updates in summary pipeline (13fdcc5e)
- fix(home): only renew liveness on heartbeat pong (c9dad847)
- fix(usage,auth): propagate request-scoped error rule classification to usage fail.code (18883a57)
- Merge pull request #7397 from sususu98/fix/request-scoped-errors-usage-fail-code (40e5a40f)
- fix(openai): inject placeholder reasoning_content for compat Claude tool calls (0e0cab0d)
- Merge pull request #7403 from router-for-me/home (1855209d)
- fix(openai): start responses websocket keepalive after upgrade (46d48eb5)
- fix(claude): embed tool schemas with rejected property names in descriptions (f0c9c2d0)
- fix(codex): support local compaction for compatible Responses endpoints (61f1ad5e)
- fix(compaction): strip text format constraints and configuration_update from summary requests (d576416a)
- fix(claude): treat cli-bg x-app header as native claude code client (6876a2eb)
- Merge pull request #7413 from sususu98/feat/codex-compat-compaction-7406 (905637da)


#### What's Changed
* fix(usage,auth): propagate request-scoped error rule classification to usage fail.code by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7397
* fix(home): only renew liveness on heartbeat pong by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/7403
* fix(codex): support local compaction for compatible Responses endpoints by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7413

---

### 8.0.63 (2026-11-10)

#### Changelog

- feat(cmd): add -login-proxy flag for CLI OAuth logins (bebd92c4)
- fix(devin): count cache-write tokens in total input (eb6e25ab)
- fix(watcher): update active auth directory and fsnotify watch on runtime auth-dir changes (628e54ab)
- Merge pull request #7378 from ngvoicu/fix/devin-usage-cache-write (8de6e3fe)
- Merge pull request #7370 from whale9820/feat/oauth-login-proxy (dae6007d)
- feat(models): add claude-fable-5-2 and gemini-omni-1.2-flash to model registry (19a0a854)
- fix(codex): allow hosted image_generation injection on standard Responses without reasoning (714f0526)
- fix(claude): bump Claude Code CLI fingerprint baseline to 2.1.321 (b4e7dbd2)
- Merge pull request #7392 from adamentwistle/fix/claude-cli-baseline-2.1.321 (1649a002)
- fix(claude): extend preserved thinking and per-turn timing gates to Claude Fable 5.2 (6db7d4b8)


#### What's Changed
* fix(devin): count cache-write tokens in total input by @ngvoicu in https://github.com/router-for-me/CLIProxyAPI/pull/7378
* feat(cmd): add -login-proxy flag for CLI OAuth logins by @whale9820 in https://github.com/router-for-me/CLIProxyAPI/pull/7370
* fix(claude): bump Claude Code CLI fingerprint baseline to 2.1.321 by @adamentwistle in https://github.com/router-for-me/CLIProxyAPI/pull/7392

#### New Contributors
* @ngvoicu made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7378
* @whale9820 made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7370
* @adamentwistle made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7392

---

### 8.0.61-build.4 (2026-11-09)

rootfs 维护
- refactor: 全量升级 v3 map 对象化映射架构与零软链重构，修复 README 下载量徽章

---

### 8.0.61-build.3 (2026-11-09)

Dockerfile 维护
- fix(build): 为 cliproxyapi 及 cpamp 的 Dockerfile 资产下载注入防 504 抖动重试与多源 fallback

---

### 8.0.61-build.2 (2026-11-09)

rootfs 维护
- feat(migration,healthcheck): 引入一次性迁移延迟清理状态机与双轨精准探活机制
- refactor(storage): 适配 HA 新版 addon_config 存储隔离架构并重构 map 权限矩阵

---

### 8.0.61-build.1 (2026-11-09)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 8.0.61 (2026-11-08)

#### Changelog

- docs(readme): mention cpa-status in Hermes entry (418b824c)
- docs(readme): add SWE-2 Flash to Devin models (59a2b353)
- fix(codex): preserve SIWC rotations and honor renewal windows (80ee739f)
- fix(codex): reuse the issued SIWC client during CLI reauthorization (3891ebaa)
- fix(codex): defer SIWC renewal during macOS maintenance wakes (8c6d8b18)
- fix(auth): retain partition failures alongside SIWC wake cancellation (baec297f)
- test(codex): make SIWC power-state checks deterministic (03c394ee)
- fix(codex): retain SIWC renewal windows in refresh receipts (a46be7ae)
- Merge pull request #7306 from kdcokenny/docs/swe-2-flash-availability (0e071088)
- feat(plugin-store): support opt-in release cache refresh on store listing (f69db99d)
- Merge branch 'codex/pr-7311' into dev (466b28da)
- fix(codex): harden SIWC refresh deferral and expires_in parsing (09b3a579)
- fix(responses): sanitize orphan tool outputs lacking call_id (05e668cf)
- feat(auth): support session-affinity-rebind-on never mode (40c16182)
- feat(pluginhost): expose token modality details in usage.handle (00748974)
- Merge pull request #7281 from duu261/docs/readme-cpa-status (681ce41b)


#### What's Changed
* docs(readme): add SWE-2 Flash to Devin models by @kdcokenny in https://github.com/router-for-me/CLIProxyAPI/pull/7306
* Fix SIWC renewal and defer refresh during macOS maintenance wakes by @JehudaRajasa in https://github.com/router-for-me/CLIProxyAPI/pull/7311
* docs(readme): mention cpa-status in Hermes entry by @duu261 in https://github.com/router-for-me/CLIProxyAPI/pull/7281

#### New Contributors
* @JehudaRajasa made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7311

---

### 8.0.60-build.1 (2026-11-08)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 8.0.60 (2026-11-07)

#### Changelog

- fix(auth): keep native Codex available during SIWC recovery (5f38d557)
- Merge pull request #7305 from router-for-me/fix/codex-refresh-uncertain-outcome (bbefed68)
- fix(openai): replace responses websocket transcript when pending tool calls are unanswered (f4d3f061)
- fix(pluginhost): reuse content-addressed plugin shadow copies across restarts (b5b724d0)
- fix(openai): skip whitespace-only reasoning when opening Claude thinking blocks (69637a66)
- fix(claude): drain streamed response body after message_stop to reuse upstream connections (ce38c75c)
- fix(translator): preserve standalone Claude output_config.effort on OpenAI requests (e6931d51)
- fix(openai): prevent SSE keep-alive injection mid-line during image streaming (91e0dee8)


#### What's Changed
* fix(auth): keep native Codex available during SIWC recovery by @GavinKung in https://github.com/router-for-me/CLIProxyAPI/pull/7305

---

### 8.0.59 (2026-11-07)

#### Changelog

- fix(codex): prevent replay after uncertain refresh outcomes (68cd7572)
- feat(management): expose oauth_provider in credential list (0559fa3c)
- fix(codex): normalize small output budgets for all source formats (bfac8586)
- fix(codex): normalize nested custom tools across Chat Completions round trips (2443e883)
- fix(codex): preserve prompt cache prefix when loading deferred tools via ToolSearch (374056f2)
- Merge pull request #7308 from WizisCool/feat/management-oauth-provider (c9f97398)
- feat(auth): enhance OAuth provider handling with explicit hints and metadata preservation (482efbf5)
- fix(claude): align OAuth authorization state and scopes (ea0b4712)
- Merge pull request #7317 from router-for-me/fix/claude-oauth-authorization-parameters (eabcd01d)
- fix(claude): keep mid-session responses system items in place to preserve prompt cache (27762819)
- fix(translator): preserve reasoning and text across multi-part gemini and antigravity chunks (c5251b57)


#### What's Changed
* feat(management): expose oauth_provider in credential list by @WizisCool in https://github.com/router-for-me/CLIProxyAPI/pull/7308
* fix(claude): restore OAuth login compatibility by @GavinKung in https://github.com/router-for-me/CLIProxyAPI/pull/7317

---

### 8.0.58 (2026-11-06)

#### Changelog

- feat(models): add gpt-6-chat-thinking to registries (c1842be2)
- fix(claude): correct gemini tool result and signature translation (55c05f70)
- fix(codex): normalize small claude output budgets (9be48133)
- fix(claude): show cooldown retry time in error messages (e458999b)
- fix(auth): preserve terminal responses across execution paths (1d4e0549)
- Merge pull request #7294 from router-for-me/fix/home-terminal-request-boundaries (2c16b1a3)
- fix(executor): support Codex remote compaction v2 on native Devin route (fb77445f)
- fix(codex): reject unsupported hosted image requests (d1e5cc60)
- Merge pull request #7295 from router-for-me/fix/codex-hosted-image-request-scope (e5e6ad1e)


#### What's Changed
* fix(auth): preserve terminal responses across execution paths by @GavinKung in https://github.com/router-for-me/CLIProxyAPI/pull/7294
* fix(codex): reject unsupported hosted image requests by @GavinKung in https://github.com/router-for-me/CLIProxyAPI/pull/7295

---

### 8.0.57 (2026-11-05)

#### Changelog

- fix(usage): clear consumed queue slot in usage manager dispatcher (f2e255f7)
- fix(codex): handle Responses-Lite hosted image_generation compatibility (8fb60326)
- feat(devin): update devin_models.json with swe-2-flash, nemotron-3-5-super, and gpt-6-1-terra (a3c84a37)
- fix(auth): keep count_tokens 501 and unsupported capability responses availability-neutral (1c537211)
- fix(meta): send X-Tbh-Contributor-Mode header only for contributor models (c2f402b4)

---

### 8.0.56 (2026-11-05)

#### Changelog

- fix(logging,clienterror): classify mid-stream cyber blocks as 400 and persist error logs (c3938b72)
- fix(logging,executor): preserve Claude Fast classified error status and cap deferred body buffering (0a94b2ae)
- perf,fix(logging,websocket): avoid 200 OK body buffering and synchronize ws disconnect error logging (69a032de)
- fix(executor): classify non-stream Claude policy refusals as 400 request faults (03a8743c)
- fix(executor,handlers): require stream-level evidence for Gemini filter blocks and pre-log terminal chunk errors (508ac2bc)
- fix(handlers): record TTFT for direct plugin executor routes (f208c908)
- feat(codex): add support for gpt-image-2.6 models (7a7d37ec)
- Merge pull request #7262 from Nciae-Zyh/feat/codex-gpt-image-26 (010de194)
- fix(openai): bridge client tool_search in Chat Completions Responses translator (8c9a7851)
- fix(openai): translate thinking content-part arrays in Claude response translator (6044c5d1)
- fix(executor,logging): preserve Antigravity usage evidence, sparse Claude refusal identity, and Home stream error logs (be691624)
- Merge pull request #7242 from sususu98/fix/cyber-block-request-fault-and-error-log (6897eebd)
- fix(codex,auth): bypass SIWC for OpenAI image requests and route directly to Codex images endpoint (dfe8b182)
- fix(openai): expose terminal 429 error frames on responses websocket (b5e6027c)
- Merge pull request #7265 from sususu98/fix/codex-openai-image-bypass-siwc (62c58a74)
- fix(auth): pass context and headers to availableAuthsForSelector in HasAlternativeTargetForModel (585f97de)


#### What's Changed
* feat(codex): add support for gpt-image-2.6 models by @Nciae-Zyh in https://github.com/router-for-me/CLIProxyAPI/pull/7262
* fix(clienterror,logging): classify mid-stream cyber blocks as 400 and persist error logs by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7242
* fix(codex,auth): bypass SIWC for OpenAI image requests and route directly to Codex images endpoint by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7265

#### New Contributors
* @Nciae-Zyh made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7262

---

### 8.0.55 (2026-11-04)

#### Changelog

- feat(kvstore): add local bbolt key-value store and integration routing (ec14dc47)
- fix(executor): support Codex remote compaction v2 on openai-compatible routes (d57270f4)
- feat(claude): persist cloaked session date pins in persistent KV store (e6e5708e)

---

### 8.0.54 (2026-11-04)

#### Changelog

- feat(usage): extract cached image/audio and interactions modality tokens (6d7e6a3b)
- fix(thinking): prefer Claude mid-conversation effort directives in usage extraction (fb30a9e8)
- fix(devin): honor Claude mid-conversation effort directives when selecting model variants (061ffe6f)
- fix(codex): sanitize invalid characters in Codex input item IDs (606e667a)
- fix(pluginhost): abort hot reload on quiesce failure and coordinate usage replay (6e103599)
- Merge pull request #7231 from sususu98/feat/usage-cached-modality-tokens (196ca839)
- feat(antigravity): bump fallback version to 2.29.0 and add changelist mapping (f72f8bfd)
- feat(auth): extract Antigravity model discovery to sdk/auth (f3762c64)
- refactor(auth): route Antigravity model JSON operations through ojson (f49bd5d9)
- Merge pull request #7238 from sususu98/feat/antigravity-models-discovery-sdk-auth (cbf0188e)
- fix(auth): clone parsed model IDs and preserve nil unknown catalogs (0e02765c)
- chore(deps): update github.com/router-for-me/moego to v0.1.2 (78a9cc9a)


#### What's Changed
* feat(usage): extract cached image/audio and interactions modality tokens by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7231
* feat(auth): extract Antigravity model discovery to sdk/auth by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7238

---

### 8.0.53 (2026-11-03)

#### Changelog

- fix(auth): prevent auto-refresh spin for disabled credentials with rejected refresh tokens (e5827065)
- fix(claude): keep Fable-only 429 rejections model-scoped when 5h headers are omitted (0130d6f3)
- fix(devin): sanitize embedded exec tool phrases and stop retrying request-caused 403 errors (e25b7daf)
- fix(antigravity): map safety and filter finish reasons to refusal in claude response translator (24b04548)
- fix(management): honor targeted OAuth re-login across all built-in providers (d3899771)
- fix(codex): disable supports_image_detail_original for non-codex catalog routes (a1eeb60e)
- fix(claude): drop replayed web search citations when search results are missing (9acf81d3)
- fix(pluginhost): isolate unix plugin dlopen crashes with a preflight subprocess probe (dde469d3)
- fix(agents): enforce usage of moego libraries for JSON and Base64 operations (54778bd3)
- feat(config): support native-entrypoints configuration for Claude Code clients (6d4102f3)
- fix(pluginhost): preserve disabled auth state across plugin refreshes (04208efa)
- fix(translator/gemini): nest Claude tool_result images inside functionResponse.parts (be864305)
- fix(devin): keep sealed reasoning items sent back via the Responses API (b3442f65)
- Merge pull request #7229 from maomaocun/fix/devin-responses-reasoning-passthrough (193debb8)
- refactor(translator): build Devin thought step with a single ojson.Doc (cfa25b4a)
- fix(codex): preserve and forward max_output_tokens across request translators (01b24f1f)


#### What's Changed
* fix(devin): keep sealed reasoning items sent back via the Responses API by @maomaocun in https://github.com/router-for-me/CLIProxyAPI/pull/7229

#### New Contributors
* @maomaocun made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7229

---

### 8.0.52-build.2 (2026-11-03)

CI 变更
- chore(cliproxyapi): update PANEL_VERSION 1.14.5 → 1.14.10
- chore(cliproxyapi): update PANEL_VERSION 1.14.5 → 1.14.10

---

### 8.0.52-build.1 (2026-11-03)

#### Changelog

- fix(auth/antigravity): request aicode OAuth scope (7c627ffb)
- fix(helps): release TransportCache mutex on builder panic and retire purged entries (8a82bed5)
- fix(pluginhost): scope model execution streams to the owning plugin and instance (3698b159)
- fix(config): include connection-pool settings in credential deduplication keys (8643ea56)
- fix(api/middleware): finalize request logging on handler panic (a5795047)
- fix(translator): normalize omitted and function roles in Gemini ingress translators (c888ff72)
- Merge pull request #7187 from sususu98/fix/gemini-omitted-content-role-7186 (06ec5eac)
- Merge pull request #7164 from sususu98/fix/transport-cache-panic-unlock-7162 (32e3fd55)
- Merge pull request #7165 from sususu98/fix/credential-dedup-connection-pool-7163 (ef04e83a)
- Merge pull request #7166 from sususu98/fix/request-logging-finalize-on-panic-7161 (f31d60aa)
- Merge pull request #6315 from SomSamantray/fix/antigravity-aicode-scope (533687e4)
- fix(pluginhost): reject model stream registration after concurrent teardown (d96b1941)
- Merge pull request #7167 from sususu98/fix/pluginhost-model-stream-ownership-7159 (d7af3711)
- refactor: migrate gjson, sjson, and base64 to MoeForge/moego (6e6afab9)


#### What's Changed
* fix(translator): normalize omitted and function roles in Gemini ingress translators by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7187
* fix(helps): release TransportCache mutex on builder panic and retire purged entries by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7164
* fix(config): include connection-pool settings in credential deduplication keys by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7165
* fix(api/middleware): finalize request logging on handler panic by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7166
* fix(auth/antigravity): request aicode OAuth scope by @SomSamantray in https://github.com/router-for-me/CLIProxyAPI/pull/6315
* fix(pluginhost): scope model execution streams to the owning plugin and instance by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7167

#### New Contributors
* @SomSamantray made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6315

#### PANEL_VERSION (seakee/CPA-Manager-Plus v1.14.10)
#### CPA Manager Plus v1.14.10

> 35 commits (including merges) · 37 files changed · +1323 / -108

> [English →](https://github.com/seakee/CPA-Manager-Plus/blob/v1.14.10/docs/release-notes/v1.14.10-en.md)

<!-- cpamp-update
{
  "summary": {
    "zh": "新增跨提供商凭证置顶，修复 CPA 模型排除规则展示、历史价格恢复、插件默认配置及页面参数同步，并补齐 CPA v8 API Key 分组只读代理。",
    "en": "Adds cross-provider credential pinning and fixes model exclusion precedence, historical pricing recovery, plugin defaults, URL state sync, and read-only CPA v8 API-key group proxying."
  },
  "update": {
    "breaking": false,
    "migration_required": false,
    "minimum_direct_upgrade_version": null,
    "upgrade_guide_url": "https://github.com/seakee/CPA-Manager-Plus/releases/tag/v1.14.10"
  },
  "compatibility": {
    "minimum_cpa_version": "v7.3.4"
  }
}
-->

#### Overview

v1.14.10 是 v1.14.9 之后的 1.x 功能完善与问题修复版本。新增常用凭证置顶，并修复模型排除优先级、历史价格读取、插件配置默认值及同页面 URL 状态同步问题。Manager Server 还补充了范围受限的 CPA v8 API Key 分组只读转发。不包含 v2 架构改造。

#### Changes

### 凭证管理与页面交互

- **凭证置顶（#1098、#1102）**：可在表格或卡片视图置顶关注的凭证；符合当前筛选条件的置顶项按置顶先后排在列表前列，其他项仍按原排序。图钉改为账号名称旁的轻量按钮，避免遮挡提供商标识。置顶状态仅保存在当前浏览器，选择模式下不提供置顶操作。
- **模型排除的实际生效规则（#1080）**：按 CPA 版本区分 OAuth 排除优先级。CPA v6.10.8–v8.0.32 合并全局和凭证规则；v8.0.33+ 的非空凭证列表覆盖全局规则，空列表继承全局规则。模型数量、徽标、操作状态和编辑提示按实际生效规则展示；新增凭证排除时避免意外重新放开全局已排除模型。无法识别版本时采取保守的编辑限制。
- **同页面 URL 状态（#1099）**：修复仅变更查询参数或锚点时页面未收到新地址的问题。凭证管理的筛选、搜索、排序、布局和详情状态能与 URL 保持一致，刷新、前进后退及分享链接可还原当前视图；修复快速输入时旧地址回写覆盖新搜索条件的问题。
- **插件默认配置（#1073）**：当保存的插件配置缺少某字段时，配置抽屉显示 CPA 提供的声明默认值；已显式保存的 false、0、空字符串或 null 不受影响。仅展示默认值不会把它写入配置文件。未提供默认值的旧版 CPA 仍保持原有行为。

### Manager Server 与数据读取

- **历史价格恢复（#1083）**：当历史价格投影缺失或过期、但原始用量事件仍完整时，按原始事件恢复价格读取，避免部分用量分析和凭证历史查询因投影缺口报错。确实丢失的历史事件不会被臆造补齐；不改变价格、数据库结构或已存储数据。
- **CPA v8 API Key 分组只读代理（#1097）**：Manager Server 仅向已验证的 CPAMP 管理员转发 `GET /v8/management/config/api-keys` 及其子路径，供插件页面读取分组名称和密钥标识。拒绝写入及其他 v8 管理路径，并拦截路径穿越；CPA Panel 模式保持原状。

### 维护

- **依赖安全（#1093）**：更新仅在开发工具中使用的 Zod 锁定版本，解除依赖漏洞扫描对 CI 的阻断；不改变运行时依赖行为。
- **依赖升级策略（#1070）**：关闭例行 Dependabot 版本升级 PR，依赖升级回归开发迭代与针对性安全维护；不改变产品运行逻辑。

#### Upgrade Notes

- 从 v1.14.9 正常更新并重启即可；无数据库迁移、凭证重建或配置格式变更。
- 凭证置顶仅在当前浏览器保留，不跨设备同步，也不会越过既有筛选；文件重命名或身份标识变化后旧置顶可能不再匹配。
- 模型排除行为由运行的 CPA 版本决定，尤其注意 v8.0.33+ 的凭证级非空列表覆盖规则；本次调整的是 CPAMP 的解释与编辑交互，不会修改上游优先级。
- Manager Server 模式读取 CPA v8 API Key 分组需要上游支持该 v8 接口；经同域名反向代理部署时应检查 [反向代理说明](https://github.com/seakee/CPA-Manager-Plus/blob/v1.14.10/apps/docs/deployment/reverse-proxy.md) 中的对应路径。该接口仅限管理员只读访问。
- 完整 Muse / Meta 功能的 CPA 最低兼容基线仍为 **v7.3.4+**；此版本没有提高整体最低版本。
- 相关修复已通过合入时的测试和当前 dev 必需检查；正式发布仍以 Release Dry Run 及发布工作流为准。

---

### 8.0.52 (2026-11-03)

#### Changelog

- fix(auth/antigravity): request aicode OAuth scope (7c627ffb)
- fix(helps): release TransportCache mutex on builder panic and retire purged entries (8a82bed5)
- fix(pluginhost): scope model execution streams to the owning plugin and instance (3698b159)
- fix(config): include connection-pool settings in credential deduplication keys (8643ea56)
- fix(api/middleware): finalize request logging on handler panic (a5795047)
- fix(translator): normalize omitted and function roles in Gemini ingress translators (c888ff72)
- Merge pull request #7187 from sususu98/fix/gemini-omitted-content-role-7186 (06ec5eac)
- Merge pull request #7164 from sususu98/fix/transport-cache-panic-unlock-7162 (32e3fd55)
- Merge pull request #7165 from sususu98/fix/credential-dedup-connection-pool-7163 (ef04e83a)
- Merge pull request #7166 from sususu98/fix/request-logging-finalize-on-panic-7161 (f31d60aa)
- Merge pull request #6315 from SomSamantray/fix/antigravity-aicode-scope (533687e4)
- fix(pluginhost): reject model stream registration after concurrent teardown (d96b1941)
- Merge pull request #7167 from sususu98/fix/pluginhost-model-stream-ownership-7159 (d7af3711)
- refactor: migrate gjson, sjson, and base64 to MoeForge/moego (6e6afab9)


#### What's Changed
* fix(translator): normalize omitted and function roles in Gemini ingress translators by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7187
* fix(helps): release TransportCache mutex on builder panic and retire purged entries by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7164
* fix(config): include connection-pool settings in credential deduplication keys by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7165
* fix(api/middleware): finalize request logging on handler panic by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7166
* fix(auth/antigravity): request aicode OAuth scope by @SomSamantray in https://github.com/router-for-me/CLIProxyAPI/pull/6315
* fix(pluginhost): scope model execution streams to the owning plugin and instance by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7167

#### New Contributors
* @SomSamantray made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6315

---

### 8.0.51 (2026-11-01)

#### Changelog

- chore(meta): match Muse Code 1.4.14 client headers (d9a688e6)
- fix(meta): include Muse namespace in tool-bearing requests (b147b8d2)
- fix(xai): support Grok Imagine Video 1.5 Lite (f0ddc38f)
- fix(auth): skip automatic Codex refresh without renewal credentials (95f125ff)
- fix(auth): preserve disabled credential refresh backoff (7b4c64b0)
- fix(xai): preserve Lite resolution and catalog fallback (c69cdd93)
- docs(auth): explain Codex refresh token key requirement (9513c2d5)
- feat(pluginstore): support plugin locales normalization and management passthrough (ce39bc62)
- Merge pull request #7143 from router-for-me/fix/codex-no-refresh-token-spin (24f97440)
- feat(pluginhost): expose per-entry name and logo for multi-entry OAuth plugins (53ff2f9e)
- fix(translator): normalize numeric schema constraints when converting parameters (#7149) (ec06c3cb)
- Merge pull request #7113 from zoidypuh/pr/muse-1414-client-headers (4448b96e)
- fix(translator): preserve developer roles in responses to chat completions (00b76771)
- fix(gemini): preserve parallel responses tool output batches across developer notices (3ac38498)
- Merge pull request #7142 from gabrielrinaldi/fix/grok-video-1.5-lite (7cad1cb7)


#### What's Changed
* fix(auth): prevent Codex refresh spin without refresh tokens by @LTbinglingfeng in https://github.com/router-for-me/CLIProxyAPI/pull/7143
* fix(meta): add Muse tool namespace for subscription requests by @zoidypuh in https://github.com/router-for-me/CLIProxyAPI/pull/7113
* fix(xai): support Grok Imagine Video 1.5 Lite by @gabrielrinaldi in https://github.com/router-for-me/CLIProxyAPI/pull/7142

#### New Contributors
* @zoidypuh made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7113
* @gabrielrinaldi made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7142

---

### 8.0.49 (2026-11-01)

#### Changelog

- feat(claude): add opt-in visible Codex commentary with preserved replay (cc4b9949)
- fix(gemini): strip empty part objects from systemInstruction (#7136) (4c46f0aa)
- feat(pluginhost): allow plugins to register multiple OAuth login entries (a8dbebab)
- fix(antigravity): strip empty part objects from Gemini systemInstruction.parts (f42f5871)
- fix(antigravity): discard excess functionResponse parts per turn in fixCLIToolResponse (#7137) (234217d0)
- perf(antigravity): make selectGroupResponses O(N+M) and deduplicate systemInstruction sanitize (250d5981)

---

### 8.0.48 (2026-10-30)

#### Changelog

- test(openai): assert websocket disconnect error event (fa42f390)
- fix(devin): classify JSON control character errors (02ee3139)
- Merge pull request #7092 from sususu98/fix/slow-test-disconnect (56efc81f)
- fix(aistudio): buffer fragmented relay SSE frames (7df437c8)
- fix(aistudio): add relay SSE frame reassembly helper (498170a4)
- feat(usage): capture structured Anthropic Messages upstream usage details (89e472f3)
- feat(usage): capture structured xAI usage across chat, responses, and media (24840fdd)
- feat(usage): capture structured OpenAI and Codex usage across responses, chat, and images (01551f5f)
- feat(usage): capture structured Gemini, Vertex, AI Studio, and Antigravity usage (bd5ec531)
- perf(usage): optimize stream usage observation and large payload parsing (d5eb4ca1)
- fix(usage): preserve stream failure usage, multipart image params, and provisional zero search counters (97dd3a4a)
- fix(home): restrict websocket access in home mode (a6b4477b)
- fix(usage): preserve output_item.done tool counts and multiline SSE usage (82deffb9)
- Merge pull request #7074 from sususu98/feat/structured-usage-7054 (eabcb1b7)
- Merge pull request #7095: reassemble AI Studio SSE frames (265ca179)
- Merge pull request #7102 from router-for-me/aistudio (d30edd7f)
- fix(logging): prevent deferred request retention on Responses WebSockets (4cb98e3c)
- Merge pull request #7106 from router-for-me/fix/responses-ws-deferred-logging (8dfb45d2)
- fix(auth): write the cooldown state next to the auth file when auth-dir is relative (43068c86)
- fix(openai): keep incomplete streams without [DONE] out of credential cooldown (f013eb66)
- feat(codex): guide recovery when automatic credential renewal becomes impossible (514d09f7)
- fix(translator): translate mid-conversation Claude tool_addition blocks (12d97cfe)
- Merge pull request #7109 from eaxeax/fix/cooldown-state-relative-auth-dir (67beb7a6)
- feat(pluginhost): allow model registrars to publish models for multiple providers (bc81923b)
- fix(gemini): preserve Claude tool-result error semantics (#6838) (81de4b9c)
- fix(antigravity): preserve Claude tool-result error semantics (068fe153)
- fix(codex): expand recognized CPA compaction capsules before forwarding to OpenAI (dbb70621)


#### What's Changed
* Fix WebSocket disconnect test and Devin diagnostics by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7092
* feat(usage): capture structured upstream usage details across Anthropic, xAI, OpenAI/Codex, and Gemini by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7074
* fix(aistudio): reassemble SSE frames across relay chunks by @wozhenbang2004 in https://github.com/router-for-me/CLIProxyAPI/pull/7095
* fix(home): restrict websocket access in home mode by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/7102
* fix(logging): prevent deferred request retention on Responses WebSockets by @GavinKung in https://github.com/router-for-me/CLIProxyAPI/pull/7106
* fix(auth): write the cooldown state next to the auth file when auth-dir is relative by @eaxeax in https://github.com/router-for-me/CLIProxyAPI/pull/7109
* fix(gemini): preserve Claude tool-result error semantics by @GavinKung in https://github.com/router-for-me/CLIProxyAPI/pull/6838

#### New Contributors
* @wozhenbang2004 made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7095
* @eaxeax made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7109

---

### 8.0.47 (2026-10-29)

#### Changelog

- perf(pluginhost): allow frontend auth providers to opt out of request body delivery (e324e481)
- feat(pluginhost): support raw request body byte-range patching (0fe38224)
- docs(readme): add Nia Live Demo to "Who is with us?" (535110e1)
- Merge pull request #7082 from nia-teams-admin/docs/add-nia-live-demo (3f2b8f28)
- fix(responses): use tsc_ item id prefix for Gemini tool search calls (90c447d3)


#### What's Changed
* docs(readme): add Nia Live Demo to "Who is with us?" by @nia-teams-admin in https://github.com/router-for-me/CLIProxyAPI/pull/7082

#### New Contributors
* @nia-teams-admin made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7082

---

### 8.0.46 (2026-10-28)

#### Changelog

- fix(openai/responses): drop response.metadata for non-Codex clients (86d951cd)
- docs(readme): update Kimi model availability (8365de86)
- perf: index web-search support to remove registry write-lock convoy (bc807104)
- perf(executor): decode upstream zstd synchronously and sniff unlabeled bodies lazily (3c948a58)
- docs(readme): add GPT-6.1 Terra (b4cbda59)
- Merge pull request #7057 from lucasnsaraujo/docs/add-ebb (a9e0d48a)
- Merge pull request #6989 from kdcokenny/docs/kimi-k31-availability (f6d29ec7)
- Merge pull request #7023 from JohnsonRan/patch/response-decode-sync-zstd (ba26dea0)
- perf(api): reuse response compression encoders with a smaller zstd window (16c6b4bd)
- test(api): measure open-stream heap with empty encoder pools (12f2cafe)
- Merge pull request #6995: index web-search support (e30575dc)
- feat(registry): index web-search support (58874f3b)
- Merge pull request #7022: reuse response compression encoders (f6ee1e64)
- refactor(api): reuse response compression encoders and add tests (a3e76891)
- Merge pull request #6970 from soulmachine/responses-drop-metadata-non-codex (f7342c38)
- feat(api): filter private metadata in OpenAI responses and improve SSE framing recovery (ae65e26d)
- fix(responses): reject late websocket interrupts after terminal events (9717e325)


#### What's Changed
* docs: add Ebb to "Who is with us?" by @lucasnsaraujo in https://github.com/router-for-me/CLIProxyAPI/pull/7057
* docs(readme): update Kimi and OpenAI model availability by @kdcokenny in https://github.com/router-for-me/CLIProxyAPI/pull/6989
* perf(executor): decode upstream zstd synchronously and sniff unlabeled bodies lazily by @JohnsonRan in https://github.com/router-for-me/CLIProxyAPI/pull/7023
* perf: index web-search support to remove registry write-lock convoy by @leaderlemon in https://github.com/router-for-me/CLIProxyAPI/pull/6995
* perf(api): reuse response compression encoders with a smaller zstd window by @JohnsonRan in https://github.com/router-for-me/CLIProxyAPI/pull/7022
* fix(openai/responses): drop response.metadata for non-Codex clients by @soulmachine in https://github.com/router-for-me/CLIProxyAPI/pull/6970

#### New Contributors
* @lucasnsaraujo made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/7057
* @leaderlemon made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6995
* @soulmachine made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6970

---

### 8.0.45 (2026-10-27)

#### Changelog

- perf(thinking): skip document copies when deleting absent fields (6b56ce6c)
- fix(signature): recognize Vertex bare-Tink Gemini thought signatures (58a4d04f)
- fix(signature): scope Vertex bare-Tink replay to Vertex targets (1398f273)
- Merge pull request #6959 from JohnsonRan/patch/thinking-delete-missing-nocopy (c3767123)
- fix(codex): treat turn_rate_limit_exceeded as transient capacity with retry hint (9a35fa12)
- feat(codex): add workspace and cloud agent orchestrator restrictions to client models (19398539)
- fix(signature): pin Vertex bare-Tink recognition to observed key ids (a8582fba)
- Merge pull request #7016 from sususu98/fix/vertex-gemini-thought-signature-7007 (023dd2ad)
- fix(interactions): normalize gemini stream sse lines (be929f07)
- fix(signature): do not reject Antigravity CAQS signatures by channel ID (7517549a)
- Merge pull request #7042 from sususu98/fix/antigravity-caqs-channel-id (437386db)
- fix(models): preserve channel prefix in Gemini model names during prefix registration (908e95d9)
- feat(registry,management): support on-demand v8 management refresh for model catalogs (10417e5b)
- fix(responses-ws): keep downstream websocket open on upstream Codex disconnect (f73e66ac)
- fix(devin): log apply_patch rejection diagnostics and recover complete bare patches (b4f59d70)
- fix(images): apply payload default rules to xAI image endpoints (826bb167)
- feat(translator): support Vertex streaming functionCall partialArgs conversion (64316127)
- fix(codex): retry another credential on early websocket 429 without closing downstream (86a1aabf)
- fix(auth,usage): snapshot request state to avoid reading reused gin.Context (#7056) (b7442218)
- fix(api): prevent incomplete unauthenticated request bodies from exhausting descriptors (477605dc)
- fix(middleware): bound zstd decompression output and window in request logging (ad8bdd3f)


#### What's Changed
* perf(thinking): skip document copies when deleting absent fields by @JohnsonRan in https://github.com/router-for-me/CLIProxyAPI/pull/6959
* fix(signature): recognize and scope Vertex bare-Tink Gemini thought signatures by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7016
* fix(signature): do not reject Antigravity CAQS signatures by channel ID by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7042

#### New Contributors
* @JohnsonRan made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6959

---

### 8.0.44 (2026-10-26)

#### Changelog

- fix(handlers): report cancellation when stream closes before first chunk (712e4970)
- fix(auth,pluginapi,usage): share per-selection ID between Scheduler.Pick and UsageRecord (e5321f53)
- feat(codex): add full-chain compression for Codex upstream and downstream traffic (064e008b)
- fix(translator): map Claude thinking_tokens to reasoning_tokens in OpenAI chat usage (43f5386b)
- fix(codex): restore Codex commentary history via internal thinking signature marker (531721bf)
- fix(api): explicitly allow Authorization in CORS preflight responses (058b803b)
- perf(pluginhost): gate request interceptor body delivery behind schema v7 opt-out (6fe654bf)
- fix(interactions): emit [DONE] sentinel after terminal usage frame in Antigravity and Gemini streams (ede07caf)
- feat(discovery): align TXT schema with draft-su-ai-gateway-discovery-00 (8a982a52)
- chore(config): deprecate discovery advertise-management (b214385c)
- fix(claude): handle forced tool restrictions in claude 5.5 (1d45a5f3)
- fix(antigravity): accept bare content-block lists in interactions input (37bd18b0)
- fix(discovery): resolve split mDNS responses with scoped bounded caches (11e5f67b)
- docs(discovery): describe LAN resolution limits and trust boundaries (999526c7)
- fix(gemini): keep truncated HTTP 200 streams out of credential cooldown and failover (aa4130e6)
- Merge pull request #7010 from sususu98/feat/discovery-ietf-draft (ec81e70a)
- docs(readme): remove APIMart sponsor sections and assets (1f917e77)


#### What's Changed
* feat(discovery): align LAN discovery with IETF AI gateway draft by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/7010

---

### 8.0.43 (2026-10-25)

#### Changelog

- fix(lint): resolve go vet lostcancel and static analysis warnings from v8.0.42 (2bb6ac6f)
- fix(codex): bind duplex websocket turns to requested client model after interceptor rewrites (6340fe43)
- fix(openai): isolate duplex turn reauthorization from gin context and enforce bound principal (3e7a21e2)
- fix(watcher): preserve file snapshot binding on persisted auth updates (32dd2c86)
- fix(auth): restore re-logged credentials to rotation after refresh failures (21553509)
- fix(util): defer Gemini array placeholder items until after ref and allOf resolution (b2fda98e)
- fix(plugin): preserve caller scope for replayed Claude OAuth MCP tool aliases (e48d780f)
- fix(xai): deduplicate tools when promoting historical additional_tools (0c61b12c)
- fix(cliproxy): back off home subscriber retries (ce433b37)
- Merge pull request #6969 from router-for-me/home (cf4fc4e7)
- fix(vertex): default credential location to global (ba06ec58)
- fix(translator): preserve finishReason in Codex and OpenAI to Gemini streams (bdde391d)
- feat(devin): aggregate swe-2 lightning UIDs into swe-2-lightning model (3dae075d)
- feat(management): support session-scoped OAuth proxy with per-account persistence (#6973) (27f3abfb)
- fix(openai): report buffered stream error when responses websocket data channel closes first (0fe4cc2c)
- fix(handlers): report stream cancellation when channel closes with canceled context (90fe5b23)
- test(executor): fix race conditions in flaky websocket executor tests (84e83441)
- fix(aistudio): translate every SSE frame of a relay stream chunk (30780351)


#### What's Changed
* fix(cliproxy): back off home subscriber retries by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/6969

---

### 8.0.42 (2026-10-24)

#### Changelog

- fix(store,home): handle repository index and packfile corruption and wrap Redis connections with cancelable dialer (0d3ca1d3)
- fix(kimi): share thinking replay across K3.1 Pro variants (ab139b45)
- fix(antigravity): restore non-stream tool signatures and preserve stream call indices (da21f1e5)
- fix(pluginhost): strip credential headers across cross-origin redirects (9d08f0d4)
- fix(pluginhost): translate plugin count_tokens replies as token counts (44d1ddf5)
- feat(pluginabi): carry retry-after metadata from plugin executor errors (35e834da)
- fix(home): close underlying transport synchronously when canceling rebalance RPCs (50147aec)
- fix(pluginhost): apply user payload rules to plugin executor requests (e42eee6e)
- fix(pluginhost): run canonical thinking pipeline before plugin execution (c9af5290)
- fix(logging): prevent path traversal vulnerabilities in request log filenames (179d43dc)

---

### 8.0.41 (2026-10-23)

#### Changelog

- feat(home): add cluster latency telemetry and probing (e45f9426)
- Merge pull request #6903 from router-for-me/home (41a4b9f4)
- fix(codex): map commentary phase messages to thinking blocks in Claude response translator (376015c3)
- fix(claude): preserve tool arguments for implicitly open empty object schemas (e1fb2521)
- fix(signature): sign the first Gemini function call after a text part (e5434f65)
- fix(gemini): populate token limits in Gemini model catalog responses (83cb1b95)
- fix(gemini/vertex): preserve non-content finish reasons and surface prompt blocks (3f5d3a16)
- fix(schema): preserve Gemini $ref sibling constraints (29150a22)
- fix(api): add RESP protocol bounds validation and connection panic recovery (888f2382)
- fix(usage): preserve interactions token semantics when merging stream usage (8289ec4c)


#### What's Changed
* feat(home): add cluster latency telemetry and probing by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/6903

---

### 8.0.40 (2026-10-23)

No changelog available.

---

### 8.0.39 (2026-10-22)

#### Changelog

- fix(openai): reauthorize responses websocket turns and support denied status (b9bb031d)
- chore(deps): bump Go version to 1.26.10 and update dependencies (633a294f)
- fix(auth,watcher): preserve runtime cooldowns on file snapshots and re-read stale/persisted auth files (#6844) (d5816d5e)
- perf(util): skip Gemini schema cleanup when building Responses tool reverse identity map (ac3cd66f)
- fix(codex): hold response.metadata during stream bootstrap buffering (9e79552f)
- fix(claude): map model_context_window_exceeded to length in chat completions (c2dfec28)
- fix(claude): map model_context_window_exceeded to incomplete max_output_tokens on responses (d495e24c)
- fix(claude): validate cloak_mode never headers against configured defaults (d2e61d19)
- fix(auth): skip token rejection and refresh for request-scoped 401 rules (4138edb1)
- fix(vertex): use regional endpoint hosts for multi-region us and eu locations (88732ad5)
- fix(translator): keep tool_use-deferred Claude web search open across tool outputs (df860eb9)
- fix(responses): add context_length_exceeded code to Claude prompt overflow stream errors (43f27e3a)
- test(translator): skip replay target model allocation budget test under race detector (ad09c779)
- fix(watcher): preserve file credentials when auth directory is unreadable during full scan (57a12996)
- fix(management): read Handler.cfg under h.mu in OAuth login flows and token save helpers (8bd17955)
- feat(usage): report effective outbound service tier after payload rules (07b5a7a1)
- ci(workflow): bump Go version to 1.26.10 in release pipeline (ceb045a1)

---

### 8.0.38-build.1 (2026-10-22)

底包更新至 9.5.1，无功能变更

---

### 8.0.38 (2026-10-21)

#### Changelog

- feat(home): add planned cluster rebalance handoff (befcba23)
- fix(codex): preserve explicit parallel_tool_calls false in OpenAI translators (99d1698f)
- perf(claude/responses): resolve namespaces from cached state and extract request echo once (f4a2d040)
- Merge pull request #6832 from router-for-me/home (73478825)
- Merge pull request #6834 from router-for-me/perf/responses-echo-claude (9ec96fef)
- perf(codex/chat): cache tool metadata per stream instead of rescanning per tool call (74e7ff60)
- Merge pull request #6836 from router-for-me/perf/codex-chat-tool-cache (2957d100)
- fix(antigravity): preserve tool call replay continuity and caller isolation (80aa2b1d)
- fix(auth): inherit parent credentials for guardian reviews (2f6f2924)
- fix(thinking): preserve standalone Claude effort on Codex requests (009f8d7a)
- docs(readme): add Chenju sponsor to README files (d232ee10)
- fix(codex): use original oauth credentials for alpha search (0db19025)


#### What's Changed
* feat(home): add planned cluster rebalance handoff by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/6832
* perf(claude/responses): resolve namespaces from cached state and extract request echo once by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/6834
* perf(codex/chat): cache tool metadata per stream instead of rescanning per tool call by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/6836

---

### 8.0.37 (2026-10-21)

#### Changelog

- feat(vertex): support per-model and per-credential openapi routing settings (d44f8682)
- feat(pluginhost): add host.auth.models callback for per-credential model lookup (4846a289)
- feat(management): add read-only SIWC credential status endpoint (06fd5b8b)
- fix(claude): drop empty text blocks and skip them during cache_control injection (df07b1e5)
- fix(gemini): preserve usage after terminal stream cancellation (b12db8c3)
- perf(util): precompute Claude tool-name collision policy (80d04e19)
- perf(gemini/claude): map tool names without rescanning the request (83189e5f)
- perf(antigravity/claude): resolve request metadata once per stream (c0e619d5)
- Merge pull request #6828 from router-for-me/perf/translator-stream-metadata (33da6eca)
- perf(codex/claude): cache short-to-original tool name map per stream (95e15777)
- Merge pull request #6829 from router-for-me/perf/codex-claude-tool-names (b2e1ab21)
- perf(openai/responses): extract request echo in one pass and drop request retention (3b153145)
- Merge pull request #6831 from router-for-me/perf/responses-echo-openai (3fa76394)


#### What's Changed
* perf(translator): cache per-stream request metadata and precompute Claude tool-name mapping by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/6828
* perf(codex/claude): cache short-to-original tool name map per stream by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/6829
* perf(openai/responses): extract request echo in one pass and drop request retention by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/6831

---

### 8.0.36 (2026-10-20)

#### Changelog

- fix(openai): preserve tool_use stop reason and omitted-index parallel tool calls for Claude responses (c449529e)
- fix(translator): map completion_tokens_details.reasoning_tokens in non-stream Responses translator (7db0935a)
- docs(readme): add Xcode sponsor and kedaya.ai to Japanese README (3f0cef01)
- fix(usage): parse flat reasoning_tokens dialect in OpenAI-compat usage (SGLang) (e198f3cd)
- fix(meta): measure streaming TTFT on effective token frames (9d463e39)
- feat(executor): pass through downstream User-Agent and set default xAI User-Agent (5026f365)
- fix(executor): count completed reasoning items toward TTFT (f434192a)
- Merge pull request #6794 from router-for-me/fix/meta-stream-ttft (c6447551)
- fix(antigravity): align Hub requests and invalidate versioned model caches (02e9e852)
- Merge pull request #6798 from router-for-me/fix/issue-6619-antigravity-fingerprint (9cd0de36)
- fix(claude): map refusal, context window and pause_turn stop reasons; honor parallel_tool_calls (aadb34f9)
- perf(codex): resolve replay target model once per request in Claude translator (77af3795)
- fix(auth): resolve relative SIWC binding paths against working directory (bb2d8f82)
- fix(watcher): preserve credentials when auth files return read errors during full scan (5fe203d5)
- fix(claude): scope web search result cache by upstream credential (cddc9bb8)
- fix(auth): fence SIWC bind commits against replaced credential accounts (6bbd2cb7)
- fix(openai): allow xAI image vendor aliases to fall back under force-model-prefix (8a3e7622)
- fix(translator): preserve gemini thought signatures across openai chat translations (38706390)
- fix(auth): serialize legacy auth-file uploads with SIWC bind commits (88041f0c)
- fix(claude): treat sdk-ts as native Claude Code and preserve caller headers under cloak_mode never (20c9095c)


#### What's Changed
* fix(meta): measure streaming TTFT on effective token frames by @GavinKung in https://github.com/router-for-me/CLIProxyAPI/pull/6794
* fix(antigravity): align Hub requests and invalidate versioned model caches by @GavinKung in https://github.com/router-for-me/CLIProxyAPI/pull/6798

---

### 8.0.35 (2026-10-20)

#### Changelog

- fix(util): strip readOnly and writeOnly keywords in Gemini schema cleaners (154d5144)
- feat(cache): add Home KV support to Claude web search result cache (ab9c06b4)
- feat(executor): support Codex remote-compaction v2 on Kimi and Meta Responses routes (344e0ef9)
- feat(management): add v8 SIWC credential binding (d50a1995)
- Merge pull request #6786 from router-for-me/feat/siwc-management-bind (c95c3e7b)
- fix(management): reject legacy SIWC callbacks and symlink targets (ae3ee3be)


#### What's Changed
* feat(management): add v8 SIWC credential binding by @LTbinglingfeng in https://github.com/router-for-me/CLIProxyAPI/pull/6786

---

### 8.0.34 (2026-10-19)

#### Changelog

- feat(signature): recognize Meta Muse reasoning envelopes and gate replay by target (7a0b7563)
- fix(translator): carry reasoning thought signatures through Gemini protocol (88ac14f3)
- fix(signature): make Gemini thought-signature carriage SDK-safe and order-preserving (a4660260)
- fix(signature): replay OpenRouter router-suffixed Meta Muse signatures (cc5682c5)
- feat(translator): relay reasoning signatures through the Interactions protocol (772df04b)
- fix(signature): support Meta Muse signatures across third-party Responses providers (674dbe8f)
- feat(signature): support router-suffixed GPT/Grok envelopes and multi-family Responses targets (be9fbd94)
- fix(signature): strip OpenRouter private RouterSuffix on official and non-OpenRouter upstreams (a68c7d8e)
- fix(logging): escape request path in access log to prevent log injection (4337f1f0)
- Merge pull request #6738 from sususu98/feat/meta-muse-signature-replay (29076c98)
- feat(util): inline local schema references in Gemini cleaners and preserve literal values (c558d320)
- feat(management): add safe Modify method for auth records with epoch validation and locking (d69962e4)
- feat(watcher): protect credentials from unindexed deletion during incomplete or in-place file writes (7484a521)
- feat(management): add support for static and plugin model definitions retrieval by channel (50cfd238)
- perf(gemini): pin request payload and resolved tool maps per stream in OpenAI response translators (5de9de9a)
- feat(auth): increase Codex proactive refresh lead to 96 hours and improve rejected token handling (feb63984)
- feat(auth): snapshot plugin scheduler and release host lock during executor registration (1ad175b6)
- feat(auth): enable expired antigravity AI credits negative hint recovery and retry logic (904ec710)
- perf(openai): cache stream preferences and tool maps per stream in Claude response translator (030d17ed)
- feat(cache): add Claude web search result caching and restoration for sessions (9d453bc0)
- fix(api): allow empty home model catalog (07feedf7)
- fix(api): reject home models error envelopes (4d34502f)
- Merge pull request #6765 from router-for-me/models (3bbd1652)
- feat(vertex): support partner and open models via endpoints/openapi route (d9451cb6)
- feat(claude): strip Claude Code identity on API keys with cloak mode never or uncloak (084b9ca7)
- fix(openai): preserve model prefix when routing xAI image requests (45ccd9c3)
- fix(codex): advertise direct tool mode and disable responses lite for non-codex routes (8df4e42a)
- fix(codex): reconcile replayed web_search_call history with tool declarations (e7d4c731)


#### What's Changed
* feat(signature): support Meta Muse & router-suffixed reasoning signatures across Responses, Claude, Gemini, and Interactions by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/6738
* fix(api): allow empty home model catalog by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/6765

---

### 8.0.33 (2026-10-18)

#### Changelog

- docs(readme): add Hermes CLIProxyAPI Provider to "Who is with us?" (8071ef59)
- Merge pull request #6684 from duu261/docs/readme-hermes-cliproxyapi-provider (cba68c25)
- feat(claude): synthesize adaptive thinking block binding for preserved-thinking models (e13bc9a1)
- feat(claude): support `between_tools` thinking disable type and adaptive fallbacks (ad9e456d)
- feat(gemini): strip unsupported contentMediaType and contentEncoding JSON schema keywords (a43026d7)
- feat(runtime): detect upstream stream truncation across executors and proxy handlers (4f2e5270)
- feat(auth): prevent stale file snapshots from overwriting later persisted state (c4c1d43e)
- test(cliproxy): stabilize antigravity dynamic registration lifecycle tests (16b53545)
- feat(runtime): optimize antigravity schema sanitization to scale linearly with declarations (b8d4e14a)
- feat(meta): filter subscription usage telemetry from SSE streams and responses (3a072298)
- feat(cliproxy): reconcile latest auth state when model registration is superseded mid-flight (f75ea073)
- feat(runtime): narrow Claude per-minute rate-limit cooldown when short Retry-After is present (db1bab01)
- fix(oauth): restore credential exclusion priority (b015f208)
- Refactor authentication exclusion handling and improve model registration (94d1a9a0)
- fix(auth): tolerate invalid excluded models on load (1a28c61e)
- docs(config): clarify oauth excluded-models priority (bb428247)
- fix(auth): preserve plugin excluded models on synthesis (3e309fb4)
- Merge pull request #6691 from router-for-me/fix/oauth-credential-exclusion-priority (69d0ff8e)
- fix(cliproxy): apply excluded models to plugin models (d7005b63)
- fix(pluginhost): bind catalog-only plugin models to credentials (adc436ff)
- feat(pluginhost): preserve auth identity and model registration for relative auth paths (a7608a8a)
- feat(pluginhost): remove max line buffer size limit in stream executor to preserve usage telemetry (66c27581)
- feat(sdk): expose antigravity user agent helpers (acaab599)
- feat(discovery): add robust mDNS host conflict resolution and IP binding fallback (294ed097)
- Merge pull request #6737 from router-for-me/plugins (2422c6b0)


#### What's Changed
* docs(readme): add Hermes CLIProxyAPI Provider to "Who is with us?" by @duu261 in https://github.com/router-for-me/CLIProxyAPI/pull/6684
* fix(oauth): restore credential exclusion priority by @LTbinglingfeng in https://github.com/router-for-me/CLIProxyAPI/pull/6691
* fix(cliproxy): apply excluded models to plugin models by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/6737

#### New Contributors
* @duu261 made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6684

---

### 8.0.32 (2026-10-16)

#### Changelog

- feat(docs): add kedaya.ai as a new AI model API relay service provider in README files (e7003d2a)
- feat(claude): clean and normalize Claude tool arguments against original schemas (202b8b8c)
- feat(claude): add session date pin retention to preserve continuity across credential switches (7604d3df)
- test(meta): handle client disconnect gracefully after terminal stream events (088e4457)
- feat(devin): add account-wide quota exhaustion tracking and credential cooldown refresh (b946d54e)
- feat(claude): add automatic thinking block binding and beta policy for preserved-thinking models (911f49cb)

---

### 8.0.31 (2026-10-16)

#### Changelog

- feat(claude): pin validated request body per-stream in OpenAI Responses translation (7a511e4d)
- feat(management): add optimistic concurrency control with ETag and If-Match to v8 config endpoints (fa68946a)
- feat(pluginhost): add content-addressed shadow copies for dynamic library loading (355fd10e)

---

### 8.0.30 (2026-10-15)

#### Changelog

- feat(config): add operator overrides for Claude header defaults and client request ID modes (9db0729f)
- feat(config): add operator overrides for Claude header defaults and client request ID modes (4e8a4125)
- feat(config): add PreapareConfigFileForUpload and seed remote storage with hashed secrets (f9437700)
- feat(executor): drop trailing thought-only model turns in Gemini Vertex requests (ceb4397f)
- fix(watcher): guard management saves against stale config reloads and serialize file updates (1631875b)
- feat(util): strip unsupported discriminator keyword from JSON schemas for Gemini and Antigravity (e9ba5c50)
- fix(xai): drop web_search options the Responses API rejects (bbfd7886)
- feat(claude): map incomplete OpenAI Responses tool status to tool_result is_error (59930ba3)
- Merge pull request #6642 from trukhinyuri/fix/xai-web-search-unsupported-args (207d119d)
- fix(auth): protect active model and credential cooldowns from being cleared by stale in-flight execution successes (35af74f9)
- feat(registry): add gemini-4-argon model definition (74592556)
- feat(vertex): honor full /publishers/ prefix in API-key base-url (2d7f5377)
- Merge pull request #6658 from xyonium/feat/vertex-api-key-full-baseurl (5be2cdab)


#### What's Changed
* fix(xai): drop web_search options the Responses API rejects by @trukhinyuri in https://github.com/router-for-me/CLIProxyAPI/pull/6642
* feat(vertex): honor full /publishers/ prefix in API-key base-url by @xyonium in https://github.com/router-for-me/CLIProxyAPI/pull/6658

#### New Contributors
* @xyonium made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6658

---

### 8.0.29 (2026-10-14)

#### Changelog

- feat(registry): add gemini-3.8 model variants and update test cases (a19a8ecd)
- feat(claude): ensure unique tool use IDs across turns in Gemini response translator (58257007)
- feat(gemini): treat MALFORMED_FUNCTION_CALL as retryable API error in Claude translation (7f2f17d7)
- fix(antigravity): correct token usage calculations for cached tokens in Gemini responses (912a038b)
- feat(registry): add muse-wonder-full-1.0 model variants and update context limits (f9ac397b)
- fix(antigravity): raise fallback client version to 2.23.0 (8fb633c9)
- feat(pluginapi): expose config field defaults (50eaed0d)
- feat(claude): add timeout and retry logic for silent TLS handshakes (345cc9d5)
- refactor(config): move tls-handshake-timeout-seconds to root request configuration (b3dc6c3f)
- feat(antigravity): flatten multi-branch tool unions for Claude model requests (5efe9758)
- fix(cliproxy): add model registration fencings and epoch-checked publications to prevent superseded updates (08e5762a)
- feat(watcher): add file removal tracking and single-file auth snapshotting for robust deletion reconciliation (5fc580b1)

---

### 8.0.28 (2026-10-14)

#### Changelog

- docs(readme): clarify Antigravity Claude 5.5 availability (a4a545c0)
- docs(readme): add Haiku 5.5 and refresh Antigravity availability (02efbf13)
- fix(claude): restore passthrough MCP tools wrapped with their full mcp__ name (02fc76b1)
- Merge pull request #6543 from RoySRose/pr/claude-oauth-wrapped-full-mcp-name (fb87727d)
- docs(readme): note Meta Muse Wonder availability (333f62b3)
- docs(readme): list Muse Wonder models first (50bfc50f)
- feat(registry): add muse-wonder-1.0 models (4c159069)
- feat(registry): add web_search native capability (4f9630df)
- fix(claude): keep prompt cache when tool_search discovers the first deferred tool (97ba1e89)
- Merge pull request #6560 from gracjankubicki/fix/tool-search-deferred-anchor (1fbb06d5)
- fix(server): prevent data races during concurrent config access and reloads (e235fb3d)
- fix(schema): preserve multi-branch anyOf/oneOf unions during schema sanitization (a0fd8448)
- feat(gemini): support client-executed tool_search in OpenAI Responses translator (77fd91e8)
- feat(registry): add claude-haiku-5-5 and remove legacy gemini models (f62d4d28)
- feat(httptransport): add request-scoped HTTP transport decorator (51952a7b)
- docs(readme): note Gemini 4 Argon availability (39ace7e9)
- docs(readme): keep Gemini model list consistent (c96d9c92)
- Merge pull request #6327 from kdcokenny/docs/antigravity-claude-55-availability (f88b6b2f)
- feat(registry): add gemini-4-argon-high model (866d84d0)
- feat(sse): implement CodexSSEScanner for improved event data handling (7795de19)
- feat(registry): add gemini-4-argon model (6143cc11)
- feat(kimi): support schema normalization for namespaced tools and input tool lists (40ce0e01)
- fix(codex): strip out-of-range int64 numeric bounds from tool schemas (57d005fe)
- fix(cliproxy): treat HTTP/2 closed connection errors as transient lifecycle drops (56eee6a4)
- fix(server): prevent data races during concurrent config access and reloads (e230a04b)
- feat(translator): use unique prefixes for fallback item IDs in OpenAI responses stream (b0db5448)
- fix(server): prevent data races during concurrent config access and reloads (81573f04)
- feat(claude): support model-specific default max tokens from registry in OpenAI chat completions (0d18d3b3)


#### What's Changed
* fix(claude): restore passthrough MCP tools wrapped with their full mcp__ name by @RoySRose in https://github.com/router-for-me/CLIProxyAPI/pull/6543
* fix(claude): keep prompt cache when tool_search discovers the first deferred tool by @gracjankubicki in https://github.com/router-for-me/CLIProxyAPI/pull/6560
* docs(readme): update Claude, Gemini and Meta model availability by @kdcokenny in https://github.com/router-for-me/CLIProxyAPI/pull/6327

#### New Contributors
* @RoySRose made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6543

---

### 8.0.27-build.2 (2026-10-13)

Dockerfile + rootfs 变更
（本次构建无代码变更）

---

### 8.0.27-build.1 (2026-10-13)

Dockerfile + rootfs 变更
（本次构建无代码变更）

---

### 8.0.27 (2026-10-13)

#### Changelog

- feat(streaming): support send-keepalive-before-ft option (519d590e)
- Merge pull request #6557 from devbymak/docs/add-sub2api (bf934162)


#### What's Changed
* docs: add sub2api to "Who is with us?" by @devbymak in https://github.com/router-for-me/CLIProxyAPI/pull/6557

#### New Contributors
* @devbymak made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6557

---

### 8.0.26 (2026-10-12)

#### Changelog

- test(claude): pin executor clock in tool_search disabled golden (77cf88b0)
- fix(executor): preserve websocket sessions across reload and auth removal (1e37b52b)
- feat(server): support max-request-body-bytes request body limit (dd7b4334)
- feat(auth): enhance plugin auth handling with multi-auth support and improved state management (fdbc6103)
- Merge pull request #6548 from gracjankubicki/fix/tool-search-golden-date (a27799ec)


#### What's Changed
* test(claude): pin executor clock in tool_search disabled golden by @gracjankubicki in https://github.com/router-for-me/CLIProxyAPI/pull/6548

#### New Contributors
* @gracjankubicki made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6548

---

### 8.0.24-build.1 (2026-10-12)

Dockerfile + rootfs 变更
（本次构建无代码变更）

---

### 8.0.24 (2026-10-12)

#### Changelog

- fix(claude): ignore invalid and null cache control entries in executor (be8c35f2)
- Merge pull request #6499 from seakee/docs/update-cpamp-description (763b41d4)
- fix(codex): shorten over-length tool call IDs in chat completions (b0debb35)
- fix(auth): preserve upstream error cooldown on canceled stream contexts (5dbd92a0)
- fix(devin): do not seed input token estimates for claude streams (cad1b503)
- feat(usage): propagate access provider and native key metadata to usage records (37fe2608)
- fix(antigravity): omit tool_calls from default streaming delta template (dfe0a0ef)
- docs(readme): remove aiberm sponsorship (3de4e248)
- feat(claude): support Codex client tool_search on the Responses API (58c0f6a2)
- fix(claude): address tool_search review findings (a68ad134)
- refactor(registry): use model getters for Devin and Meta (18b6cc8a)
- Merge pull request #6525 from router-for-me/models (d739485d)
- Merge pull request #6520 from gitrvc-hub/fix/claude-responses-tool-search (82912f24)
- feat(executor): add Responses tool_search strip and legacy model helpers (48ad3487)
- feat(claude): emit native deferred tools and tool_reference for tool_search (aeec5e97)
- feat(config): add native-tool-search switch for Claude API keys (ae33711c)
- feat(claude): fall back to pre-tool-search translation on unsupported upstreams (52992659)
- feat(codex): advertise tool search only for natively supported Claude routes (11f04c20)
- fix(claude): drop cache_control from deferred tool_search tools (8eed08ef)
- feat(config): add upstream.claude.tool-search switch (77e3d0d3)
- feat(claude): gate Responses tool_search translation behind upstream.claude.tool-search (956c3da1)
- feat(claude): honor upstream.claude.tool-search in executor, catalog and server (03a3cfec)
- fix(claude): pin upstream.claude.tool-search per request (29bd0415)
- test(claude): cover a reload between tool_search fallback and translation (ce518c9b)
- feat(sponsorship): add Modelflare sponsorship details to README files (0cb6ecfd)
- fix(assets): update Modelflare logo image (f1d4a94e)
- Merge branch 'pr6520' into dev (89006da1)
- fix(gemini): ensure trailing user turn for function response with media (15d2148b)
- fix(antigravity): drop trailing thought-only model turns (a2718314)
- feat(antigravity): persist model capability hints in auth metadata (091ff27f)


#### What's Changed
* docs: update CPA-Manager-Plus description in multilingual READMEs by @seakee in https://github.com/router-for-me/CLIProxyAPI/pull/6499
* refactor(registry): use model getters for Devin and Meta by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/6525
* feat(claude): support Codex client tool_search on the Responses API by @gitrvc-hub in https://github.com/router-for-me/CLIProxyAPI/pull/6520

#### New Contributors
* @gitrvc-hub made their first contribution in https://github.com/router-for-me/CLIProxyAPI/pull/6520

---

### 8.0.23-build.1 (2026-10-10)

CI 变更
- feat(addons): 为 6 个 addon 补充图标

---

### 8.0.23 (2026-10-10)

#### Changelog

- fix(codex): preserve resolved upstream model in direct openai image requests (51bde0ff)
- fix(claude): defer stream message delta emission to trailing usage chunk (9a7db8e3)
- fix(claude): preserve mid-conversation effort directives during system insertion (2d8ec73b)
- fix(openai-compat): measure streaming TTFT on effective token frames (f8e4a840)
- fix(auth): skip local filtering for home dispatch (4a8ecf5c)
- Merge pull request #6488 from router-for-me/fix/openai-compat-stream-ttft (84740392)
- fix(executor): normalize and restore non-portable tool call IDs (e9c8769a)
- Merge pull request #6490 from router-for-me/home (9612b7ac)
- fix(xai): reset terminal error on websocket connection configuration (76c87ce9)
- fix(codex): handle late response interrupts on websocket sessions (d318bcc3)


#### What's Changed
* fix(openai-compat): measure streaming TTFT on effective token frames by @sususu98 in https://github.com/router-for-me/CLIProxyAPI/pull/6488
* fix(auth): skip local filtering for home dispatch by @hkfires in https://github.com/router-for-me/CLIProxyAPI/pull/6490

<!-- auto-generated by CI -->
