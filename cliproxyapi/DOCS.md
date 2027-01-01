# CLIProxyAPI for HA（单包双模式）

多账号 AI CLI 网关 + CPAMP v2 管理面板（支持 `PANEL_MODE` 切换 `lite` 轻量版 / `full` 完整版）。本文档覆盖安装、配置、数据路径与故障排查。

- 上游网关：[router-for-me/CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI)
- 管理面板：[cpamp-hq/cpamp](https://github.com/cpamp-hq/cpamp)（原 `seakee/CPA-Manager-Plus`）
- 上游文档：[help.router-for.me](https://help.router-for.me/)

---

## 1. 这是什么

CLIProxyAPI（下称 CPA）把各 AI 厂商的 **CLI/OAuth 账号**（Gemini CLI、OpenAI Codex、Claude Code、Antigravity、Grok、Kimi、Devin 等）统一转换为 **OpenAI / Gemini / Claude 兼容 API**，供局域网内的任意客户端或 SDK 调用，并支持多账号轮询、会话粘性与故障切换。

本加载项 = CPA 官方 release 二进制 + **CPAMP 轻量面板**（单文件 `management.html`，直接替换官方管理界面，无额外进程、数据库或端口）。

> ⚠️ 合规提示：使用订阅账号接入 API 属于非官方逆向用法，可能违反上游服务条款并带来账号风控风险；请仅用于本人授权账号，自行评估风险。

## 2. 安装后第一次使用

1. 启动加载项（首次启动约需数十秒完成初始化）。
2. 打开 Web UI：`http://<你的HA地址>:8317/management.html`。
3. 使用**管理密钥**登录面板：
   - 首次启动自动生成随机密钥，并在**加载项日志**中打印一次，同时持久化保存于 `/config/management_key.txt`；
   - 登录后可在 Web 面板中修改密钥或配置客户端访问；后续重启均以面板内保存的设置为准。
4. 在面板的 **Accounts / OAuth** 页面添加账号（OAuth 登录或导入凭据文件）。
5. 在 **Configuration / Access** 中把示例占位 API Key（`your-api-key-1`）替换为你的真实客户端密钥。

> 占位密钥会触发 CPA 的“示例密钥安全模式”，此时代理接口处于禁用状态，属正常保护行为。

## 3. 客户端接入

- OpenAI 兼容：`http://<你的HA>:8317/v1`
- Anthropic（Claude Code 直连）：`http://<你的HA>:8317`（Anthropic Base URL）
- Gemini 兼容：`http://<你的HA>:8317`（按上游文档选择对应协议路径）

请求需携带在面板中创建的 API Key。

## 4. OAuth 回调端口

OAuth 登录（如 Codex、Antigravity）在部分流程中需要浏览器回调到本加载项：

| 端口 | 用途 | 默认状态 |
|---|---|---|
| `1455/tcp` | Codex 登录回调 | 关闭 |
| `54545/tcp` | Antigravity 登录回调 | 关闭 |
| `8085` `51121` `11451` | 其他 OAuth 流程备用 | 关闭 |

- 默认全部关闭；登录时如面板提示回调失败，请在加载项「配置 → 网络」中为该端口指定一个**宿主机端口**后重启。
- 面板一般会给出“局域网回调辅助”（把 `localhost` 替换为 HA 主机名的链接），按提示操作即可。

## 5. 配置项

| 配置项 | 说明 |
|---|---|
| `PANEL_MODE` | 默认 `lite`。`lite` 仅启动 `cli-proxy-api` (`:8317`) + HAProxy Ingress (`:8071`)，零额外常驻内存与 SQLite 写入；`full` 额外启动 CPAMP v2 外接控制面（`cpamp` `:18319` + `cpamp-ingress` 对外 `:18317`），CPA 核心仍独立从上游快速更新 |
| `PROXY_URL` | 可选。出口代理（HTTP/SOCKS5），用于上游请求与管理面板/发布文件下载。**修改后重启即回写** `requests.proxy-url`；清空则交由面板管理（不会移除已写入的代理） |

> **配置管理说明**：
> - 管理密钥仅由 Web 面板自身维护，不在加载项选项暴露，彻底消除双向同步冲突；
> - 首次启动生成的随机密钥保存在 `/config/management_key.txt`；启用 `PANEL_MODE=full` 时，CPAMP v2 管理员密钥首启生成并保存在 `/config/cpamp_admin_key.txt`；
> - CPAMP v2 仅从上游 `cpamp-native-v2` 提取 `cpamp` + `cpamp-ingress` 控制面二进制，不使用包内捆绑的旧版 `cli-proxy-api`，也不依赖内部热更槽位包 `cpamp-slot`；
> - 修改管理密钥只需在 Web 界面中调整并保存即可生效。
> - 若此前使用旧版 `cliproxyapi-cpamp`（CPAMP 1.x）且有存量 `/config/cpamp/usage.sqlite`，请**先备份并移走旧 1.x 数据库**后再启用 `PANEL_MODE=full`（CPAMP v2 与 1.x 数据库不兼容，严禁原地覆盖）。

## 6. 管理面板及其更新机制

- 面板由 CPA 本体在 `:8317/management.html` 提供服务，面板来源仓库已预配置为 CPAMP：

  ```yaml
  management:
    panel-github-repository: "https://github.com/cpamp-hq/cpamp"
  ```

- **更新逻辑**：CPA 每 3 小时检查该仓库最新 Release 的 `management.html` 资产并热更新；镜像内还内置了一份固定版本的**种子文件**，因此断网首启也有面板可用。
- 如需手动强制刷新：停止加载项 → 删除 `/data/cliproxyapi/static/management.html` → 重启（联网时会重新下载）。
- 如需换回官方面板：把 `panel-github-repository` 改为 `https://github.com/router-for-me/Cli-Proxy-API-Management-Center`。

## 7. 数据与备份

| 容器路径 | 内容 | 是否随 HA 备份 |
|---|---|---|
| `/config/config.yaml` | 主配置 | ✅ |
| `/config/auths/` | OAuth 凭据（refresh token 等） | ✅ |
| `/config/management_key.txt` | 管理密钥明文副本 | ✅ |
| `/config/options_applied.json` | 选项同步状态（判断选项是否变更） | ✅ |
| `/data/cliproxyapi/logs` | 文件日志（默认关闭，输出到加载项日志） | ❌ |
| `/data/cliproxyapi/plugins` | 插件（默认未启用） | ❌ |
| `/data/cliproxyapi/static` | 管理面板缓存 | ❌ |

> `auths/` 与 `management_key.txt` 含敏感信息，请勿分享备份文件。

## 8. 故障排查

- **打不开面板 / 提示无权限** → 确认使用管理密钥登录；确认 `management.allow-remote: true` 未被改为 false。
- **面板显示“示例 API 密钥检测”警告** → 在面板中把 `your-api-key-1` 换成真实密钥。
- **新版本 Release 面板没有更新** → 见第 6 节手动刷新步骤；或检查加载项能否访问 GitHub（可在 `PROXY_URL` / `requests.proxy-url` 中配置代理）。
- **OAuth 登录回调失败** → 参见第 4 节启用对应回调端口。
- **日志** → 加载项日志页即实时输出；如需文件日志，可在面板中开启 `logging-to-file`。

## 9. 免责声明

本加载项仅为技术封装。CPA 与 CPAMP 均为第三方开源项目，其接口、风控与兼容性由上游维护；请遵守相关平台服务条款并自担使用风险。