### 0.2.0.4 (2027-01-02)

底包更新至 9.7.1，无功能变更

---

### 0.2.0.3 (2027-01-02)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 0.2.0-build.2 (2027-01-01)

底包更新至 9.7.0，无功能变更

---

### 0.2.0-build.1 (2026-12-17)

rootfs 维护
- fix(workbuddy2api-hub,s6): adapt v2.7.7 layout/gateway and halt container on S6 permanent failure

---

### 0.2.0 (2026-12-14)

#### 下载

| 系统 | 推荐 | 其他 |
| --- | --- | --- |
| Windows 10 及以上 | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.2.0/antigravity2api-v0.2.0-windows-amd64.zip) | — |
| macOS（Apple 芯片与 Intel） | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.2.0/antigravity2api-desktop-v0.2.0-darwin-universal.tar.gz) | — |
| Linux 桌面 | [x64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.2.0/antigravity2api-desktop-v0.2.0-linux-amd64.tar.gz) · [ARM64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.2.0/antigravity2api-desktop-v0.2.0-linux-arm64.tar.gz) | — |
| Linux 服务器 | [x64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.2.0/antigravity2api-v0.2.0-linux-amd64.tar.gz) · [ARM64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.2.0/antigravity2api-v0.2.0-linux-arm64.tar.gz) | — |
| macOS 命令行 | [Apple 芯片](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.2.0/antigravity2api-v0.2.0-darwin-arm64.tar.gz) · [Intel](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.2.0/antigravity2api-v0.2.0-darwin-amd64.tar.gz) | — |

Docker 镜像见 ghcr.io/mag1cfall/antigravity2api。

#### 官方客户端对齐

- 跟进官方客户端 2.39.0 与 2.38.0，设置页“服务”分区可选择对齐的版本（`CLIENT_VERSION`），默认 2.39.0，保存后下一次请求生效
- 两个版本各有一份完整档案：版本号、构建号、会话配置与实验开关、系统提示原文、登录前上报模板与 Live 描述符都取自对应版本的官方客户端
- 新登录的账户生成一份固定的 Windows x64 设备档案，时区、界面语言、用户名、屏幕、主题、Shell 与启动耗时按账户地区与机型抽样，各账户互不相同
- 已有的 Windows 账户保留原有的设备信息，缺少的字段按原有时区补齐；在 Docker、Linux 与 macOS 上登录的账户同样使用 Windows x64 设备档案，已有的非 Windows 账户第一次加载时换成一份新的 Windows 档案，时区保持原值
- 登录前上报与冷启动事件中的启动耗时、会话库大小与项目数取自账户的设备档案
- 生成请求的 `sessionId` 按会话计算，请求带 `Content-Length`，`labels` 带 `trajectory_source`，与官方客户端相同
- 系统提示与内置工具名按各版本更新，官方工具从 15 个补到 18 个
- XHigh 档位请求的工具 Schema 类型按官方写成数字枚举
- 会话标题的生成指令与官方 2.39.0 相同，企业账户的标题请求带项目请求头；新会话首轮被上游拒绝时不生成标题
- 会话配置中账户没有下发的实验开关不再写成关闭；从 Claude 换到其他模型后，上一轮的模型按原模型上报
- 长回答续接最多 32 跳，断流后等 100 ms 至 5 s 再续接，上游要求等待超过 60 s 时停止，跳数用完时以 `MAX_TOKENS` 结束
- Live 与听写的 gRPC 连接带保活、128 MiB 收发上限、5 分钟空闲缓存、断线重连一次与账户请求头；语音会话的 Setup 字段、语言提示、关闭流程与本地模型配置查询的回复与官方相同
- 语音触发的生成请求与语音会话使用同一个会话 ID
- 不指定模型的生图请求从 API key 可用账户的目录取默认图片模型，目录里没有图片模型时使用 `gemini-3.1-flash-image`
- 冷启动的伴随请求次数与官方相同，补上 `buildWithGooglePlugins`；登录令牌过期时只刷新一次
- `loadCodeAssist` 首次没有返回套餐而返回项目时，带项目再查一次；aicode 接口返回权限范围不足的 403 后 1 小时内不再请求
- 账户代理的可用性检查不经代理请求 `www.gstatic.com/generate_204`
- Clearcut 上报不附带实验开关列表，1024 字节以上的批次 gzip 压缩，按上游给出的间隔上报，401 时最多重试 3 次
- Clearcut 事件按 2.39.0 清理，补发启动时的窗口尺寸与主题事件
- 远程会话列表遇到账户没有远程代理权限的 403 时停止轮询；空闲时每 600 秒读取一次用户信息与头像，与官方 2.39.0 的节奏相同
- 停用、待验证与登录失效的账户在空闲时不读额度、不刷新令牌；手动刷新、重新登录与验证照常可用
- 登录授权链接的参数（`prompt=consent`、32 字节 `state`、企业登录的 `provider_name`）与官方相同
- Go 工具链固定为 1.27.3，TLS ClientHello 与官方 2.39.0 逐字节一致；Live 与听写的 gRPC 客户端为 `grpc-go/1.87.0-dev`
- 与官方客户端 2.39.0 与 2.38.0 抓包逐项对照的对齐完整度从 13.25% 与 11.25% 提高到 100%

#### 修复

- `gemini-4-neon` 与 `gemini-pro-orchestrator-neon` 的请求没有费用（[#12](https://github.com/Mag1cFall/Antigravity2API/issues/12)、[#14](https://github.com/Mag1cFall/Antigravity2API/pull/14)）
- 额度用完的账户点“清除冷却”报错：额度用完显示为“额度用完”与恢复时间，可清除的冷却清除后立即可用
- 部分额度组用完的账户被整体归入“冷却中”：这类账户计入就绪，状态格写明哪一组用完与恢复时间
- 重新登录的账户仍被旧冷却挡住请求
- 修改账户代理或重新登录时，进行中的请求仍计入该账户的并发上限
- 没有许可的模型冷却在读到满额额度后被解除，账户每 15 分钟又被选中一次
- 首字备用请求发到原请求所在的同一账户；备用请求首个上游事件为错误时，该账户没有按失败原因处理
- 上游按输入本身拦截的请求被重试 4 次后返回 502，现在按各协议的输入拒绝直接返回：Gemini 为 200 与 `promptFeedback`，其余协议为 400
- 重新生成次数用完仍没有内容时客户端收到空回答，现在返回写明原因的 502，Gemini 接口保持官方形状
- 回答输出到 `max_tokens` 截断时被记成取消
- 登录令牌的刷新随请求取消，同一时刻需要刷新的请求共用一次刷新
- round-robin 重启后接着上次的顺序轮换
- 5 小时额度、预付余额用完与超额未开启的 429 被当成限流，现在按额度冷却并显示原因；`incomplete envelope` 的 400 换号重试
- 远端图片下载不经 `.env` 的 `PROXY`，现在走 `PROXY` 与系统代理，30 秒内没有响应时报错
- 只用来生图或转写的账户不定时刷新额度
- 目录没有列出图像模型时，生图借用目录中第一个模型的冷却选号
- Live 语音触发的生成换到其他账户，或超出 API key 绑定的账户范围
- 正文日志按 64 KiB 截断时，中日文末尾出现乱码
- 数据目录路径含 `%`、`?`、`#` 时数据库打不开
- 更新器直连时竞速落败的 HTTP/3 连接不释放
- 检查更新在共享出口下被 GitHub API 限流；程序装在带方括号的目录时旧版本文件残留
- 桌面版中接入页的一键导入按钮没有反应
- 快捷方式带 `--listen` 或 `--hidden` 启动桌面版时弹出控制台窗口
- 桌面版右键菜单的“粘贴”在输入框中不触发页面的粘贴处理
- 切换界面语言后，日志页的日志行与进行中阶段仍显示原语言；展开的日志字段混入中文键名
- 保存设置后关于页的客户端版本没有更新
- 管理端自己的访问记录显示“查看请求”，点开为请求记录不存在
- 额度重置倒计时被截断
- Docker 部署时登录页让用户在本机打开管理端，现在写明设置 `ADMIN_AUTH_ENABLED` 与 `ADMIN_PASSWORD` 环境变量

#### 调度与账户

- `MAX_ACCOUNT_SWITCHES` 限制 403、5xx、容量不足等非额度错误的换号次数，默认 3，`0` 为不换号；生图、转写、Live 建连与流中断后换号重新生成同样计入
- `MAX_QUOTA_SWITCHES` 限制同一请求因额度用尽（429）换号的次数，默认不限制
- `ACCOUNT_SWITCH_INTERVAL` 设置同一请求换号前从上次失败起等待的最短秒数，作用于生成、生图与转写，等待期间不占用下一个账户的并发名额
- `FIRST_EVENT_TIMEOUT` 设置单次尝试等待首个上游事件的上限，到时换号，后台 Responses 与它的自动压缩不受限制
- `MODEL_ACCOUNTS` 指定模型可用的账户，与 API key 绑定的账户取交集，没有交集时返回写明模型的 403
- `HIDE_MODELS` 隐藏的模型不出现在 `/v1/models`，请求时返回 404；额度预热不受它限制
- `HIDE_MODELS` 与 `MODEL_ACCOUNTS` 对 `MODEL_MAPPING` 别名同样生效
- 只隐藏某个思考档位时，不带档位的请求使用可见的默认档位
- 客户端已收到内容后上游出错或被拦截时，以写明原因的错误结束，由客户端按自己的策略重试
- 请求的模型不在任何账户目录时，先重读一次各账户目录再判定，新模型上线后可直接使用
- 账户因违反服务条款被封（含官方 2.38.0 起需联系支持的两种）时停用，账户页显示停用原因，重启后保留，手动启用或停用时清空（Refs [#15](https://github.com/Mag1cFall/Antigravity2API/issues/15)）
- 定时额度刷新在 `QUOTA_REFRESH_INTERVAL` 内按账户数均匀错开（[#18](https://github.com/Mag1cFall/Antigravity2API/pull/18)），跳过空闲、停用、待验证与登录失效的账户
- 周额度唤醒每个刷新周期只唤醒一个账户
- 生图、转写与 Live 请求计入账户活动
- 代理按建立连接与真实请求的结果判断可用，后台只检测端口能否连通
- 管理端“检测”经代理 CONNECT 到上游，同时检查隧道与认证；不可用的代理在有请求且距上次检测超过 1 分钟时复查，协议层失败（如 407）的代理以 CONNECT 复查，SOCKS5 代理连通上游才判为恢复，恢复后重新参与分配

#### 协议与客户端

- Interactions 接受对话中途的 `system_input` 步骤，正文作为系统提醒放进下一个 user 轮，`removed_tools` 与 `added_tools` 沿续接链生效，函数工具按名称、内置工具按类型匹配；父交互被删除后，续接仍带着它加入的工具
- Anthropic `tool_choice` 指定 `web_search` 时开启 Google 搜索；OpenAI 只声明搜索的 `required` 同样只开搜索
- 以函数调用开头的历史前补一个 user 轮，裁剪历史后的请求可以发送
- 发给 Claude 模型的 `image/jpg` 按 `image/jpeg` 发送，BMP 转为 PNG
- Claude 同轮的多个工具结果按调用顺序发送；换模型族时丢弃不属于目标族的思考签名
- Gemini 流中途的错误按标准 `data:` 帧写出，旧版 JS SDK（低于 3.2）照旧写裸 JSON
- 自动压缩的摘要请求不沿用结构化输出、输出上限与停止序列
- 计数接口按请求指定的账户与 API key 绑定的账户计数，指定账户未就绪时返回写明原因的 503
- `/v1/models` 与单模型查询按 API key 绑定的账户与指定账户给出，只列出当前 API key 能调用的模型，`MODEL_MAPPING` 别名只列出这些账户目录中的模型
- OpenAI 生图请求 `background` 为 `transparent` 时返回写明原因的 400
- 超过 4 分钟的音频按单次上限分段转写后按顺序合并
- Live 转写的用量按转写正文计数，与转写接口口径相同
- MCP 工具参数中常见的冗余 Schema 键从描述中去掉，取值范围等约束保留；整数的 `exclusiveMaximum` 与 `exclusiveMinimum` 写进描述
- CORS 预检放行 `PATCH`，浏览器中的客户端可以修改显式缓存
- `/health` 返回服务状态，Docker 镜像带健康检查

#### 拒绝句规则

- 补入 Codex 0.171.0 不带版本号的身份句、ZCode 的身份句与 OpenCode 连字符写法的 `session-move`，这些客户端的请求不再返回 429
- 跨越多句的规则命中时删去覆盖的全部句子

#### 请求账本与日志

- 正常思考的等待与流中沉默记为 INFO，不写成 WARN
- 轮转日志以 gzip 归档，`crash.log` 限制体积，额度快照与日志按保留期清理
- 流式响应在内存中只保留前 64 KiB 用于记录，请求详情显示上游正文的原始大小
- Responses 与 Interactions 的续接记录启动时只读索引，正文按需读取

#### 管理端

- 请求结束后才开始的上游尝试不显示在“进行中”列表（Refs [#11](https://github.com/Mag1cFall/Antigravity2API/issues/11)）
- 模型页可逐个切换模型是否出现在 API 中，点可用账户数勾选模型可用的账户（可用账户数只计绑定的账户），并显示每百万 token 的输入与输出单价，价目表中没有的标为“无单价”
- 设置页调度分区加入非额度换号上限、额度换号上限、换号最短间隔与单次首字超时，分两列排布
- 设置页一屏放得下的分区不出现滚动条，“远端存取”进入分区即显示各项，“未保存更改”栏不挡最后一行
- 设置页有未保存的修改时，切换页面或退出登录前在站内确认；没有修改时 `Ctrl+S` 不保存
- 首次开启远程登录时密码框提示必填，跨分区校验失败跳转后聚焦第一个出错的字段
- 由环境变量设定的设置项在调度分区同样标明
- 接入页的 API key 默认显示为 `••••` 加末 4 位，可单条显示；删除 key 后它在绑定中的选项随之消失；key 列表限高
- 接入页与首次引导可测试连接，用当前 key 发一次最小对话并显示耗时与回复，测试中可取消
- 接入页补充 Antigravity CLI、SillyTavern、Open WebUI、LobeHub、New API 的配置，命令中的 key 按 shell 与 PowerShell 规则转义；客户端按组排布并带图标
- 在运行服务的电脑上打开接入页时，可直接写入、检测与还原 Claude Code、Codex 与 OpenCode 的配置文件，只改接入所需的键，原文件备份在同一目录
- “还原”只撤销本服务写入的键，写入之后配置文件里的其他改动保留；配置文件是符号链接时改写链接指向的文件，链接保持不变
- Codex 配置把 `model_providers` 写成内联表或点分键、OpenCode 使用带注释的 `opencode.jsonc` 时，写入返回写明原因的错误，文件不动
- 检测按配置中的服务地址判断是否已指向本服务，改过端口后显示为指向别处
- 接入页的客户端配置与连接测试只使用所选 API key 能调用的模型，没有可用模型时不能写入本机配置
- 接入页修正 pi、dsh 与 Cherry Studio 的配置与链接，Windows 配置文件路径显示为 `%USERPROFILE%\`
- 日志行的消息与字段分开排版，状态码为彩色气泡，复用、空闲、代理等字段收进展开详情
- 管理端自己的访问记为 DEBUG，实时日志只显示公开 API 与服务事件
- 请求详情的上游尝试默认显示账户、状态、耗时与原因，上游地址与 traceId 在展开详情中
- 用量分项与筛选中没有消耗账户的请求写作“无账户”
- 账户页识别 Google AI Plus 套餐，排在 Free 与 Pro 之间
- 年龄受限而上游没有给链接的账户，详情给出 Google 年龄验证入口；点过验证链接回到管理端时自动核对一次账户状态
- 登录失效的账户可在详情中重新授权，授权成功后对话框保留到点“完成”；添加账户登录完成后可接着添加下一个
- 单个账户刷新时显示当前步骤与已用时间，结束后在日志中记一行
- 批量操作在按钮上显示进度
- 账户详情的模型列表可搜索，点模型查看与模型页相同的详情
- 账户备注在有空间时完整显示，放不下时省略并在悬停时显示全文
- 添加账户的登录任务进行中与完成时弹窗高度一致，完成的任务行显示剩余秒数后自动消失
- API key 输入框粘贴多行或输入逗号时拆为多个 key
- 轻提示只显示一两行结论，原因与明细可展开查看
- 撤销提示在悬停时暂停计时，删除账户与清空日志在提示结束时提交；清空日志只删除点击时已有的记录
- 实时连接断开 3 秒后才显示断线提示
- 请求页在实时连接建立前即显示数据，翻页时旧数据变淡并禁用连点；用量页切换时间范围时旧数据变淡
- 页面内容在窗口中放得下时整页不出现滚动条
- 模型页加载时保留工具栏，仪表盘冷加载不闪烁，趋势图悬停更流畅
- 登录页报错不推动下方按钮，密码错误后聚焦密码框，切换密码显示时焦点保留
- 搜索框按 `Esc` 清空并失焦，对话框里的搜索框有内容时第一次按 `Esc` 只清空搜索词；有对话框打开时按 `/` 只聚焦最上层对话框里的搜索框
- 对话框关闭按钮有悬停提示，添加账户对话框关闭时不闪回第一步
- 连续悬停多个提示时即时切换
- 关于页检查更新时行高保持不变
- 窄屏的二级导航隐藏原生滚动条
- 在请求列表中划选文字不会打开请求详情
- 登录后只跳转到站内地址
- 服务端与管理端文案补齐七种语言的译文

#### 桌面版与命令行

- 托盘从进程内取账户列表，列表变化时更新菜单
- 设置页“浏览”打开系统的选择文件夹对话框，目录尚未创建时从最近的上级目录打开
- macOS 桌面版可隐藏 Dock 图标（`HIDE_DOCK_ICON`），保存后立即生效
- 接入页的一键导入链接拉起 CC Switch、Magpie 与 Cherry Studio
- 只带 `--listen`、`--hidden` 等启动参数时运行桌面应用，不打开控制台
- `LISTEN` 的端口被占用时提示关闭占用它的程序或在 `.env` 中换端口，桌面版以对话框显示
- `OPEN_UI` 设置命令行版启动后是否打开管理端，`--open-ui` 优先
- `login` 同时接受浏览器回调与粘贴回终端的回调地址，浏览器不在本机时把地址栏中以 `http://localhost` 开头的地址粘贴回终端即可；打不开浏览器时提示手动打开链接并继续等待，粘贴前多按的回车不影响粘贴
- `health` 子命令检查运行中的服务是否应答
- 在线更新经 GitHub 发布页检查版本，发行包边下载边解压，更新请求先返回再重启，离开设置页回来后继续显示进度
- Windows 桌面版启动时删除 v0.1.0 至 v0.1.6 留在运行数据目录里的 `runtime/webview`

#### 性能

| 场景 | v0.1.12 | v0.2.0 |
| --- | --- | --- |
| 正常思考等待写入的 WARN 日志（一份运行账本） | 51,553 条 | 0 条 |
| 轮转日志占用（同一份日志目录） | 480 MiB | 35.7 MiB |
| 100 MB 流式响应的内存增长 | 97.5 MiB | 0.13 MiB |
| 100 MB 续接记录库的启动耗时 | 1,926 ms | 10.1 ms |
| 100 MB 续接记录库启动后的内存增长 | 102.6 MiB | 0.03 MiB |
| 1 MB 请求的系统提示组装与拒绝句匹配 | 14.7 ms | 5.4 ms |
| 计数时 4 MiB 图片的 PDF 检查 | 393 µs | 3.3 ns |
| 56,310 条请求的用量查询 | 7.39 ms | 5.92 ms |
| 56,310 条请求的 CSV 导出 | 831 ms | 558 ms |
| 开启正文日志时 8 个 gzip 写入器的常驻内存 | 8.2 MiB | 0.3 MiB |
| 桌面版空闲 330 秒托盘读取账户 | 6 次 | 0 次 |
| 管理端首屏请求数（首页、日志、请求、用量） | 78、51、73、64 | 36、19、32、26 |
| 日志页就绪（2000 条历史日志，CPU 4 倍降速） | 1,933 ms | 1,612 ms |
| 日志页每 200 ms 追加一条日志时 10 秒内的脚本耗时 | 1,213 ms | 786 ms |

- 管理端首屏只加载启动所需的模块，其余按页面按需加载，导航悬停时预取页面
- 日志页批量合入新日志并缓存过滤结果，常驻时占用更少
- 切换页面、打开对话框与抽屉更流畅
- 公开接口的响应对象以流式编码，内存分配减少约六成

#### 文档与构建

- README 删去组图，模型表按类别列出并指向管理端“模型”页，示例换成目录中现有的模型，配置表补充本版本的设置项并写明模型可用账户与隐藏模型可在模型页设置，末尾加入 Star 历史图
- `FIRST_EVENT_HEDGE_MODELS` 默认为 `gemini-4-carbon`
- 开发文档补全本版本的设置项、换号与冷却规则、代理检测、桌面消息与在线更新，协议文档按当前行为更新长回答续接与出错处理，长段落拆段
- CI 打包与检查并行，检查通过后才发布 Release 与镜像，Windows 资源改用 windres 生成
- 新增问题反馈、功能建议与其他共三种 Issue 模板，每人同时打开超过 3 个 Issue 时自动关闭新的；新增 PR 模板
- 前端 lint 检查未定义的样式类
- Go 依赖与前端依赖升到最新稳定版（Wails 3.1.0、tls-client 1.18.1、grpc 1.87.0-dev 等），Docker 构建阶段使用 Go 1.27.3

#### 贡献者

- @XUANJI233（[#14](https://github.com/Mag1cFall/Antigravity2API/pull/14)）
- @xiahuaaaa（[#18](https://github.com/Mag1cFall/Antigravity2API/pull/18)）

**完整变更**：[v0.1.12...v0.2.0](https://github.com/Mag1cFall/Antigravity2API/compare/v0.1.12...v0.2.0)

---

### 0.1.12-build.1 (2026-11-27)

底包更新至 9.6.0，无功能变更

---

### 0.1.12 (2026-11-22)

#### 下载

| 系统 | 推荐 | 其他 |
| --- | --- | --- |
| Windows 10 及以上 | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.12/antigravity2api-v0.1.12-windows-amd64.zip) | — |
| macOS（Apple 芯片与 Intel） | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.12/antigravity2api-desktop-v0.1.12-darwin-universal.tar.gz) | — |
| Linux 桌面 | [x64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.12/antigravity2api-desktop-v0.1.12-linux-amd64.tar.gz) · [ARM64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.12/antigravity2api-desktop-v0.1.12-linux-arm64.tar.gz) | — |
| Linux 服务器 | [x64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.12/antigravity2api-v0.1.12-linux-amd64.tar.gz) · [ARM64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.12/antigravity2api-v0.1.12-linux-arm64.tar.gz) | Docker 镜像 ghcr.io/mag1cfall/antigravity2api:v0.1.12 |
| macOS 命令行 | [Apple 芯片](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.12/antigravity2api-v0.1.12-darwin-arm64.tar.gz) · [Intel](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.12/antigravity2api-v0.1.12-darwin-amd64.tar.gz) | — |

桌面版与命令行版启动后都在 `http://127.0.0.1:8017` 提供管理页面与 API，解压即用。

#### 修复

- Windows 上“切换官方客户端账户”不再等满 10 秒，重启后的官方客户端保持原来的启动参数（适配官方客户端 2.32 起的无窗口 sidecar 进程）
- 流式输出正文之后，缺少必填参数的函数调用原样交给客户端，不再以 502 结束（v0.1.10 起的回归）
- 备用请求胜出或接管时，请求记录中的账户、会话与步序取自同一次尝试
- `MODEL_MAPPING` 别名带 `[1m]` 这类上下文窗口后缀时可以正常匹配
- 代理或网络无响应时更快判定上游连接失效
- 更新确认框中的列表符号与行内代码圆角正常显示

#### 协议与客户端

- Gemini 接口输出 `citationMetadata.citationSources`
- `/v1/images/edits` 接受 JSON 请求体，三种图片来源的遮罩都接受 GIF
- 工具 Schema 兼容 Draft-07 元组 `items`、`$ref` 与同级约束，以及 Claude 族不接受的属性键
- 首字超时备用请求的默认模型加入 `gemini-4-carbon`

#### 官方客户端对齐

- 跟进官方客户端 2.34.0：更新客户端版本、构建号、登录前与会话伴随事件、系统提示原文与实时描述符，冷启动时预读插件市场目录，同步新增的 `fetchLicenses` 伴随请求

#### 性能

| 场景 | v0.1.11 | v0.1.12 |
| --- | --- | --- |
| 切换官方客户端账户（Windows，官方 2.34.0 带常驻 sidecar） | 10.9 s | 3.1 s |
| 代理无响应时判定上游连接失效 | 165 s | 45 s |

#### 文档

- 重写中英文 README 与四份开发文档，拆分长段与长表格，内容与当前实现一致

**完整变更**：[v0.1.11...v0.1.12](https://github.com/Mag1cFall/Antigravity2API/compare/v0.1.11...v0.1.12)

---

### 0.1.11 (2026-11-22)

#### 下载

| 系统 | 推荐 | 其他 |
| --- | --- | --- |
| Windows 10 及以上 | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.11/antigravity2api-v0.1.11-windows-amd64.zip) | — |
| macOS（Apple 芯片与 Intel） | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.11/antigravity2api-desktop-v0.1.11-darwin-universal.tar.gz) | — |
| Linux 桌面 | [x64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.11/antigravity2api-desktop-v0.1.11-linux-amd64.tar.gz) · [ARM64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.11/antigravity2api-desktop-v0.1.11-linux-arm64.tar.gz) | — |
| Linux 服务器 | [x64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.11/antigravity2api-v0.1.11-linux-amd64.tar.gz) · [ARM64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.11/antigravity2api-v0.1.11-linux-arm64.tar.gz) | Docker 镜像 ghcr.io/mag1cfall/antigravity2api:v0.1.11 |
| macOS 命令行 | [Apple 芯片](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.11/antigravity2api-v0.1.11-darwin-arm64.tar.gz) · [Intel](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.11/antigravity2api-v0.1.11-darwin-amd64.tar.gz) | — |

桌面版与命令行版启动后都在 `http://127.0.0.1:8017` 提供管理页面与 API，解压即用。

#### 修复

- Live 语音模式把问题转交智能体时服务崩溃退出（[#8](https://github.com/Mag1cFall/Antigravity2API/issues/8)）
- 回答输出一部分后上游断开或异常结束时，以已输出的内容为前缀续写，客户端收到一份连贯的回答
- 原请求与备用请求中先返回的一方被过滤时由另一方接管；重新生成时先换到其他空闲账户
- 读额度时上游答复账户缺少产品许可，该账户停止接收请求并在管理端显示原因，之后读额度成功时自动恢复
- 每周额度用完的额度组不再按 5 小时额度继续调度
- 函数结果按调用 ID 对应到调用的函数名；换账户后为该账户另起会话
- 发给 Claude 模型的超大图片（单边超过 8000 像素或超过 5 MiB）先缩小再发送，透明背景铺白
- 函数参数与结果中的大整数 ID 原样发给上游
- 账户受限通知出现后，同一请求不再发到其他账户
- 上游按请求内容拒绝的 429 改为 400，并说明不是额度或限速问题

#### 拒绝句规则

- 补入 Hermes、pi、WorkBuddy、Claude Code（交互模式与不带逗号的身份句）、OpenCode 与结对编程提示中上游会拒绝的句子，这些客户端的请求不再返回 429
- 以 `。`、`！`、`？` 结尾的句子和 Windows 换行（CRLF）的文本按整句删除

#### 协议与客户端

- Codex 的 `tool_search`（客户端执行）可用，加载的工具并入本次请求的声明
- Anthropic 请求中 user 与 assistant 消息里的工具增删块（`tool_addition`、`tool_removal`）与 system 消息中的一样生效
- Claude Code 与 OpenCode 以请求头给出的会话标识用于归入同一会话
- 上下文超出模型上限时 Responses 返回 `context_length_exceeded`，Codex 据此自动压缩
- 接受 gzip 与 zstd 压缩的请求体
- 模型名带 `[1m]` 等上下文窗口后缀时按基础模型处理
- Claude 模型不接受的函数调用 ID（含不允许的字符、过长或重复）自动改写，函数结果随之对应

#### 管理端

- 请求列表的失败记录写明原因类别（容量不足、额度用完、需要验证、内容被拒）与已试过的账户数
- 在线更新前显示新版本的更新内容
- 接入页 Claude Code 可单独指定 Fable 对应的模型；导出的 OpenCode 与 pi 配置带各模型可选的思考档位
- 添加账户时可指定登录使用的代理，命令行为 `login --proxy`
- API key 可设备注名，key 列表、接入页、用量与请求详情显示备注名
- 从其他电脑访问管理端时，导出的文件由浏览器下载
- 模型映射与代理池列表限高，可滚动

#### 桌面版与命令行

- 切换官方客户端账户时先正常关闭官方客户端，再以原参数重新打开
- 命令行 `import` 读取官方 agy CLI 保存的凭据
- 检查更新最多等待 10 秒；更新后新版本没有启动时提示查看日志目录；上次运行异常退出时，启动日志写出崩溃原因与 `crash.log` 路径

#### 官方客户端对齐

- 跟进官方客户端新版本的 Orchestrator 会话事件与智能体监控配置
- macOS 上的终端命令自动执行策略与系统名与官方客户端一致

**完整变更**：[v0.1.10...v0.1.11](https://github.com/Mag1cFall/Antigravity2API/compare/v0.1.10...v0.1.11)

---

### 0.1.10 (2026-11-19)

#### 下载

| 系统 | 推荐 | 其他 |
| --- | --- | --- |
| Windows 10 及以上 | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.10/antigravity2api-v0.1.10-windows-amd64.zip) | — |
| macOS（Apple 芯片与 Intel） | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.10/antigravity2api-desktop-v0.1.10-darwin-universal.tar.gz) | — |
| Linux 桌面 | [x64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.10/antigravity2api-desktop-v0.1.10-linux-amd64.tar.gz) · [ARM64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.10/antigravity2api-desktop-v0.1.10-linux-arm64.tar.gz) | — |
| Linux 服务器 | [x64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.10/antigravity2api-v0.1.10-linux-amd64.tar.gz) · [ARM64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.10/antigravity2api-v0.1.10-linux-arm64.tar.gz) | Docker 镜像 ghcr.io/mag1cfall/antigravity2api:v0.1.10 |
| macOS 命令行 | [Apple 芯片](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.10/antigravity2api-v0.1.10-darwin-arm64.tar.gz) · [Intel](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.10/antigravity2api-v0.1.10-darwin-amd64.tar.gz) | — |

桌面版与命令行版启动后都在 `http://127.0.0.1:8017` 提供管理页面与 API，解压即用。

#### 修复

- 刷新额度或启动时遇到违反服务条款或需要验证的账户，停用或标为需要验证（[#2](https://github.com/Mag1cFall/Antigravity2API/issues/2)）
- 上游只输出了思考就断开时重新生成；长输出续接后断开时从断点续接（[#5](https://github.com/Mag1cFall/Antigravity2API/issues/5)）
- 上游以“账户受限”通知拒绝请求时，通知不再作为回答输出，该账户停用并换账户回答
- 个别账户对某个模型返回 404 时换账户回答
- 两个独立账户在同一时刻开始计时被当成共用额度，一个用完时另一个也被冷却
- 本地时区变化后启动时请求账本重建卡住
- 重试后被丢弃的尝试的用量重复计入账本
- 函数调用缺少必填参数或调用了未声明的函数时重新生成；最后一次仍缺参数时原样交给客户端处理
- 完整的函数调用之后上游以内容策略原因结束时，这次调用被丢弃并重新生成；现在按正常完成交付
- Gemini 流式响应的心跳改为官方 SDK 会跳过的空帧，Google Gen AI Go SDK 长时间等待后不再断开
- 客户端改写过上一轮函数调用的对话，计数多算上一轮的思考
- 用量页筛选不出账户为空的记录
- 通过 HTTP 远程访问管理端时复制按钮没有反应
- 管理端与服务的连接断开重连后日志页被清空
- 窄屏下搜索框的清空按钮压住输入的文字
- 窗口所在的显示器断开后，从托盘打开的窗口仍在原位置，看不到

#### 拒绝句规则

- 上游会拒绝的句子放在规则文件 `rules/rejected.txt`，服务启动时与每小时从 GitHub 取用最新版本，规则更新不需要升级软件；设置页可以查看当前规则、立即检查更新，并添加自己的规则
- 补入 omp 打开全部工具后的 3 句与 OpenCode 使用 Claude 模型时的 1 句，这些客户端的请求不再返回 429

#### 会话与调度

- 原样重发、回退改写、改写中间消息，以及中途改变系统提示或工具声明（omp 挂载技能、压缩上下文）的请求都留在原会话，上游缓存继续命中（[#6](https://github.com/Mag1cFall/Antigravity2API/issues/6)、[#7](https://github.com/Mag1cFall/Antigravity2API/pull/7)）
- 同一会话的下一轮使用上一轮成功生成的账户
- 新会话的伴随请求在后台进行，生成请求不等它们
- 原请求与备用请求中先返回的一方在给出内容前断开时，由另一方接管
- 跟进官方客户端 2.33.0：版本号、各主机的 HTTP 版本与会话事件

#### 协议

- Gemini Live API（WebSocket）：转写模型实时转写语音，Agent 模型以官方语音模式对话并输出 24 kHz 语音（[#4](https://github.com/Mag1cFall/Antigravity2API/issues/4)）
- Gemini 接口在 `/v1` 下同样可用，Google Gen AI SDK 的默认配置可以直接使用
- 公开接口的错误统一为英文，不含账户邮箱；管理端请求记录保留完整原因
- 内容策略拦截的错误写明拦截发生的时刻与拦截前已输出的内容
- 新会话第一轮的计数与上游相差 0.05%（v0.1.9 少算 15.5%）；Gemini 多轮请求的计数计入思考签名
- 函数声明中 `allOf` 里数组的 `items`、没有类型的数字枚举与字符串上的数值约束按原意发给上游
- 重新生成时，Responses 与 Interactions 流先结束已发出的思考项，最终结果只保留最后一次生成；Gemini 流的首段正文收到即写出

#### 管理端

- 单个账户导出与导入 JSON：导出前选择账户、可按账户分文件，导入前先识别文件中的账户
- 账户详情列出该账户可用的模型，以及与它共用额度的账户
- 用量页自定义时间范围，在日历上点选某天即为这一整天
- 请求趋势图悬停查看各时段数据，拖选放大
- 请求详情显示首个输出的耗时
- 下载、文件保存与选择、确认与下拉都使用产品自己的界面；桌面版右键菜单提供剪切、复制、粘贴与全选

#### 性能

会话与调度：

| 项目 | v0.1.9 | v0.1.10 |
| --- | --- | --- |
| 中途改变系统提示后第二轮的上游缓存 | 0 token | 15952 token |
| 同一会话下一轮（上一轮换过账户） | 6.55 s | 1.64 s |
| 新会话生成请求的前台等待 | 286–537 ms | 3–5 ms |
| 启动后第一个新会话 | 1850 ms | 1533 ms |

请求处理与管理端：

| 项目 | v0.1.9 | v0.1.10 |
| --- | --- | --- |
| 720 KB 请求的编码 | 2.16 ms、1.98 MB | 0.96 ms、0.83 MB |
| 启动时读取额度快照（12 个账户） | 21706 行、24.4 ms | 42 行、0.12 ms |
| 时区变化后启动的账本重建 | 卡住 | 0.56 s |
| 100 个请求 10 秒内结束时管理端每页重新读取 | 100 次 | 12 次 |

#### 贡献者

- @XUANJI233（[#7](https://github.com/Mag1cFall/Antigravity2API/pull/7)）

**完整变更**：[v0.1.9...v0.1.10](https://github.com/Mag1cFall/Antigravity2API/compare/v0.1.9...v0.1.10)

---

### 0.1.9-build.4 (2026-11-18)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 0.1.9-build.3 (2026-11-18)

patches 维护
- feat(ci,addons): unify OCI/GHCR metadata & Action Summary, update workbuddy2api-hub repo & a2api patch [skip-rebuild]

---

### 0.1.9-build.2 (2026-11-18)

Dockerfile + patches 维护
- refactor(patches): centralize apply-patches.sh via build-contexts and auto-map /src/<repo> [skip-rebuild]

---

### 0.1.9-build.1 (2026-11-17)

CI 工作流维护
- feat: unify build-time hot-patching architecture and dockerfile partitioning

---

### 0.1.9 (2026-11-16)

#### 下载

| 系统 | 推荐 | 其他 |
| --- | --- | --- |
| Windows 10 及以上 | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.9/antigravity2api-v0.1.9-windows-amd64.zip) | — |
| macOS（Apple 芯片与 Intel） | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.9/antigravity2api-desktop-v0.1.9-darwin-universal.tar.gz) | — |
| Linux 桌面 | [x64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.9/antigravity2api-desktop-v0.1.9-linux-amd64.tar.gz) · [ARM64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.9/antigravity2api-desktop-v0.1.9-linux-arm64.tar.gz) | — |
| Linux 服务器 | [x64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.9/antigravity2api-v0.1.9-linux-amd64.tar.gz) · [ARM64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.9/antigravity2api-v0.1.9-linux-arm64.tar.gz) | Docker 镜像 ghcr.io/mag1cfall/antigravity2api:v0.1.9 |
| macOS 命令行 | [Apple 芯片](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.9/antigravity2api-v0.1.9-darwin-arm64.tar.gz) · [Intel](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.9/antigravity2api-v0.1.9-darwin-amd64.tar.gz) | — |

桌面版与命令行版启动后都在 `http://127.0.0.1:8017` 提供管理页面与 API，解压即用。

#### 修复

- omp 系统提示中的 `You are omp's trusted coding assistant.` 一句使上游返回 429，omp 的请求全部失败；现在发送前整句删去，其余原文不变

**完整变更**：[v0.1.8...v0.1.9](https://github.com/Mag1cFall/Antigravity2API/compare/v0.1.8...v0.1.9)

---

### 0.1.8-build.1 (2026-11-16)

Dockerfile + rootfs 维护
- feat(s6): standardize S6-rc v3 architecture, decouple alist-tvbox services, and eliminate startup race conditions

---

### 0.1.8 (2026-11-15)

#### 下载

| 系统 | 推荐 | 其他 |
| --- | --- | --- |
| Windows 10 及以上 | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.8/antigravity2api-v0.1.8-windows-amd64.zip) | — |
| macOS（Apple 芯片与 Intel） | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.8/antigravity2api-desktop-v0.1.8-darwin-universal.tar.gz) | — |
| Linux 桌面 | [x64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.8/antigravity2api-desktop-v0.1.8-linux-amd64.tar.gz) · [ARM64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.8/antigravity2api-desktop-v0.1.8-linux-arm64.tar.gz) | — |
| Linux 服务器 | [x64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.8/antigravity2api-v0.1.8-linux-amd64.tar.gz) · [ARM64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.8/antigravity2api-v0.1.8-linux-arm64.tar.gz) | Docker 镜像 ghcr.io/mag1cfall/antigravity2api:v0.1.8 |
| macOS 命令行 | [Apple 芯片](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.8/antigravity2api-v0.1.8-darwin-arm64.tar.gz) · [Intel](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.8/antigravity2api-v0.1.8-darwin-amd64.tar.gz) | — |

桌面版与命令行版启动后都在 `http://127.0.0.1:8017` 提供管理页面与 API，解压即用。

#### 新功能

- 停用的账户也能预热：预热时临时启动，不接其他请求；预热对话框按额度组分组，默认选中各组费用最低的模型，账户全部停用时也能选择模型
- 接入页列出全部接口与常用能力，点开可查看协议、完整地址、认证、主要参数、curl 示例与官方文档
- 关闭登录对话框后可在账户页继续，登录结束后对话框保留结果；对话框关着时登录失败，账户页留下失败原因
- 远程配对令牌在有效期内保留，可手动换新，用于添加账户后自动换回生成命令
- OpenAI 模型列表带上下文与输出上限、思考档位与输入模态，omp 等客户端可直接读取

#### 改进

- 补齐全部目录模型的单价，包括 Gemini 4 Carbon、Hydrogen、Orchestrator、生图与语音转写模型；生图按图片输出单价计费，涨价日期按官方分档
- Gemini 4 长输出超过单次上限时继续生成，客户端收到完整输出，用量为各段之和
- 流式请求在上游返回首个内容前 10 秒内写出响应头并保活
- 结构化输出的格式要求写在最后一条用户消息末尾，JSON 输出更稳定
- 长文本的本地 token 计数从数秒到两分钟降到 0.1 秒以内
- 上游按输入拒绝请求时，Gemini 返回 200 与 `promptFeedback`，其余协议返回 400
- 首字节前连接断开时在同一账户再试一次，生图同样处理

#### 修复

- Claude Code、Codex、OpenCode、pi、omp、OpenClaw、Magpie 等客户端系统提示中的部分句子使上游立即返回 429；现在发送前整句删去这些句子，其余原文不变（[#3](https://github.com/Mag1cFall/Antigravity2API/issues/3)）
- 工具调用与结果之间夹着其他消息、并行调用只回传部分结果、结果找不到对应调用时请求被拒绝
- Anthropic 开启思考、模型直接调用工具时，客户端显示 Unsupported content type
- 重新生成用完仍以格式错误的函数调用或回复结束且没有输出时，返回 200 空回答
- 错误消息与后台 Responses 的失败对象不含重试时间
- 需要验证的账户在定时刷新或刷新全部后被重新启用，下一个请求再次失败
- Gemini 接口拒绝只带 id 的函数结果，`MALFORMED_RESPONSE` 结束原因显示为 `OTHER`
- 多轮结构化输出的 token 计数重复计入格式要求，引用显式缓存的请求被拒绝时用量缺少缓存 token 数

**完整变更**：[v0.1.7...v0.1.8](https://github.com/Mag1cFall/Antigravity2API/compare/v0.1.7...v0.1.8)

---

### 0.1.7-build.7 (2026-11-15)

Dockerfile 维护
- refactor(addons): complete repository-wide config streamlining, zero-option TZ, and entrypoint timezone fallback

---

### 0.1.7-build.6 (2026-11-15)

rootfs 维护
- fix(antigravity2api): restore ADMIN_AUTH_ENABLED and initial credentials for headless remote access

---

### 0.1.7-build.5 (2026-11-15)

rootfs 维护
- refactor(addons): eliminate synthetic credentials and enforce zero-default service startup

---

### 0.1.7-build.4 (2026-11-15)

rootfs 维护
- refactor(addons): streamline runtime configuration, adopt zero-option TZ, and migrate to supervisor socket

---

### 0.1.7-build.3 (2026-11-15)

rootfs 维护
- feat(antigravity2api): enable remote access by default and add sidecar two-way option sync
- chore(antigravity2api): 更新为标准 256x256 透明矢量光栅化 Antigravity 图标

---

### 0.1.7-build.2 (2026-11-15)

- **远程访问预置修复**：解决非 loopback（Docker 网桥/局域网）访问报 `401 admin_remote_disabled`（“远程登录未开启”）的问题，默认预置启用管理鉴权。
- **双向参数同步胶水层**：引入基于 `options_applied.json` 的差分调谐快照机制。出厂预置管理员凭据 `admin` / `admin`，支持在 Web 控制台随时改密（重启不覆盖、自动回填 HA Options），亦可在 HA Options 输入新密码实现灾难恢复一键覆盖重置。
- **解绑进程环境变量**：敏感凭据不通过 Docker `ENV` 导出，解除 upstream 对环境变量的强制只读锁定，确保 Web 端设置可自由编辑。

### 0.1.7-build.1 (2026-11-14)

#### 下载

| 系统 | 推荐 | 其他 |
| --- | --- | --- |
| Windows 10 及以上 | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.7/antigravity2api-v0.1.7-windows-amd64.zip) | — |
| macOS（Apple 芯片与 Intel） | [桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.7/antigravity2api-desktop-v0.1.7-darwin-universal.tar.gz) | — |
| Linux 桌面 | [x64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.7/antigravity2api-desktop-v0.1.7-linux-amd64.tar.gz) · [ARM64 桌面版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.7/antigravity2api-desktop-v0.1.7-linux-arm64.tar.gz) | — |
| Linux 服务器 | [x64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.7/antigravity2api-v0.1.7-linux-amd64.tar.gz) · [ARM64 命令行版](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.7/antigravity2api-v0.1.7-linux-arm64.tar.gz) | Docker 镜像 ghcr.io/mag1cfall/antigravity2api:v0.1.7 |
| macOS 命令行 | [Apple 芯片](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.7/antigravity2api-v0.1.7-darwin-arm64.tar.gz) · [Intel](https://github.com/Mag1cFall/Antigravity2API/releases/download/v0.1.7/antigravity2api-v0.1.7-darwin-amd64.tar.gz) | — |

桌面版与命令行版启动后都在 `http://127.0.0.1:8017` 提供管理页面与 API，解压即用。

#### 新功能

- 管理页面、托盘菜单、服务日志与管理接口错误支持七种语言，随界面语言切换
- Windows 托盘双击打开窗口，右键菜单随界面语言与深浅色显示，可直接展开各账户额度；macOS 与 Linux 单击打开窗口
- Gemini 4 Hydrogen 按一个模型公开 Low、Medium、High、XHigh 四档，`reasoning_effort` 为 `xhigh` 或 `max` 时使用 XHigh；Orchestrator 随账户目录直接可用
- 首字等待超过该模型近期常见时长时，可自动发起一路备用请求，先返回首字的一路继续，另一路取消
- 请求可用 `X-Antigravity-Account-Id` 请求头指定处理的账户
- Gemini 接口支持 cachedContents；Interactions 支持 background、webhook 与取消；Anthropic 支持 context_management
- 自订档系统指令按官方段分块编辑
- Linux 桌面包支持 Ubuntu 22.04 的 GTK 3 托盘与没有托盘时的窗口启动

#### 改进

- 上游身份与伴随请求跟进官方客户端 2.31.2：生成与其他请求改走 HTTP/2，错误上报、冷启动时序与会话上报按官方现场
- 全保留档的系统指令随账户的服务端开关与所选模型的模板变化，与官方逐字一致
- 四种协议的响应字段按官方顺序输出，补齐 Chat、Responses、Anthropic、Gemini 与 Interactions 的多项字段与输入
- 支持超多、超大图片与原生视频、PDF、音频输入
- 公开 API 的错误、额度显示与冷却：全部账户不可用时列出各账户原因，额度窗口重置后显示满额，系统睡眠期间冷却照常计时，并发请求同遇上游 500 时冷却不累加
- 账户的套餐不可用时停用该账户，账户页与日志写明上游给出的原因
- 依赖升级，修复已知漏洞

#### 修复

- 已完整发出工具调用后被上游过滤提示拦截，或上游没有结束帧就断开时，这一轮失败、客户端不执行工具；现在按正常结束，原因写入日志与请求记录
- SAFETY 等内容策略结束与过滤拦截返回客户端可自动重试的 5xx 错误
- 桌面版在系统卡顿、磁盘繁忙时窗口无响应
- Claude 族工具参数 anyOf 含没有 properties 的对象时进程退出
- 修改代理后上游请求仍走旧代理
- Gemini 族工具参数的标量节点带 items 或 properties 时上游返回 400；函数结果被 user 消息隔开时返回 400
- Codex 默认命名空间的工具被加上 `functions.` 前缀；强制工具选择在函数改名后指令仍用原名
- 客户端中途从其他服务切换过来时，历史中没有签名的工具调用让模型把调用写成正文并以 MALFORMED_FUNCTION_CALL 结束；OpenClaw 改写调用 ID 后签名补不回
- 带完整 MIME 的 input_audio、无签名 computer_call 中的截图丢失
- 远程媒体下载可经 DNS 重绑定访问本机地址，直连与经 HTTP_PROXY 代理时都会在连接前检查实际地址
- Responses 流的心跳事件序号重复
- Images 的 `output_format` 为 `webp` 时返回的不是 WebP
- 后台 Interactions 在管理端停止后仍继续生成，生成中删除的交互在完成后重新出现
- Windows 托盘账户很多时额度子菜单超出屏幕
- 上游以 200 正文返回客户端版本过低提示时按回答转发；首字节前连接重置不重新生成

**完整变更**：[v0.1.6...v0.1.7](https://github.com/Mag1cFall/Antigravity2API/compare/v0.1.6...v0.1.7)

---

# Changelog

## 0.1.7

- 初始版本发布
- 基于 Mag1cFall/Antigravity2API v0.1.7 源码编译
- 开启 `GOEXPERIMENT=boringcrypto` 与 CGO 交叉编译支持
- 引入 S6 Overlay v3 守护与原生故障熔断保护
- 接入 HAOS `app_config` 对象化隔离持久化与 Supervisor API 选项自动回填
