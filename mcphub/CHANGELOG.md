### 1.4.4.1 (2027-01-02)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.4.4 (2026-12-30)

#### Summary

MCPHub v1.4.4 brings upstream Skills to group endpoints and lets clients track long-running tools through MCP Tasks. **Before upgrading**, check commands that must run only once per connection. [Automatic STDIO negotiation](https://docs.mcphub.app/configuration/mcp-settings#upstream-protocol-negotiation) now starts a temporary probe process before the session process, even for existing servers. Set `protocolNegotiation: "legacy"` on those commands to skip the probe.

#### Features

- See online servers and capability sources on group cards. Choose which [upstream Skills](https://docs.mcphub.app/features/skills#read-skills-from-an-upstream-server) each group serves and check which server provides each Skill. (by @samanhappy in [#2121](https://github.com/samanhappy/mcphub/pull/2121) · by @11113127 in [#2049](https://github.com/samanhappy/mcphub/pull/2049))
- Use [MCP Tasks](https://docs.mcphub.app/api-reference/mcp-http#tasks) to track progress, supply requested input or cancel a task on supported shared STDIO and Streamable HTTP connections. Disable `startOnDemand` for STDIO Tasks. (by @samanhappy in [#2058](https://github.com/samanhappy/mcphub/pull/2058))
- Set client instructions for `/mcp`, `/sse` and `/mcp/$smart`. When an existing group and server share a name, you can now give the group priority. (by @samanhappy in [#2087](https://github.com/samanhappy/mcphub/pull/2087) · by @samanhappy in [#2082](https://github.com/samanhappy/mcphub/pull/2082))
- Fill in [resource templates](https://docs.mcphub.app/api-reference/servers#browse-upstream-resource-templates), preview the URI and read the resource directly from the dashboard. (by @Vikin-A1l in [#2044](https://github.com/samanhappy/mcphub/pull/2044))
- Open a server’s logs from its card or filter the Logs page by upstream server. (by @techbelievers in [#1873](https://github.com/samanhappy/mcphub/pull/1873) · by @dholakashyap in [#2106](https://github.com/samanhappy/mcphub/pull/2106))
- Check OAuth authorization separately from connection status. Optional authorization is available in the server menu. (by @tanbopiao in [#1812](https://github.com/samanhappy/mcphub/pull/1812) · by @samanhappy in [#2083](https://github.com/samanhappy/mcphub/pull/2083) · by @samanhappy in [#2120](https://github.com/samanhappy/mcphub/pull/2120))
- [Restrict SSO sign-in to verified email domains](https://docs.mcphub.app/features/authentication#restrict-sign-in-to-email-domains) and protect the last eligible SSO administrator when password login is disabled. Configure a [custom OIDC email claim](https://docs.mcphub.app/features/authentication#better-auth-github-/-google-/-local-oidc) for accounts without `mail`. Domain restrictions still require a verified email. (by @thangnm93 in [#2080](https://github.com/samanhappy/mcphub/pull/2080) · by @samanhappy in [#2116](https://github.com/samanhappy/mcphub/pull/2116))
- Rename [forwarded headers](https://docs.mcphub.app/configuration/mcp-settings#server-configuration-options) with `Source -> Target` entries in `passthroughHeaders`. (by @goul4rt in [#1872](https://github.com/samanhappy/mcphub/pull/1872))
- Use the dashboard and README in Turkish. (by @meyiLNET in [#2112](https://github.com/samanhappy/mcphub/pull/2112))
- Find Grades.com Reviews, Nano Currency (XNO), nene-video, BulkPublish, Zipline and SocialScrape in the Market. (by @mikemelen in [#2085](https://github.com/samanhappy/mcphub/pull/2085) · by @dhyabi2 in [#2084](https://github.com/samanhappy/mcphub/pull/2084) · by @tengbot in [#2095](https://github.com/samanhappy/mcphub/pull/2095) · by @azeemkafridi in [#2089](https://github.com/samanhappy/mcphub/pull/2089) · by @shmuelhizmi in [#2109](https://github.com/samanhappy/mcphub/pull/2109) · by @SocialScrape-Admin in [#2092](https://github.com/samanhappy/mcphub/pull/2092))

#### Fixes

- Avoid replaying SSE tool calls that may already have run or repeating calls that report a 401 in their result. (by @kabiirmathur in [#2067](https://github.com/samanhappy/mcphub/pull/2067) · by @TheViniAlmeida in [#2074](https://github.com/samanhappy/mcphub/pull/2074))
- Restore system-key sessions when the first request after a restart is a GET. Distinguish insufficient bearer permissions from unknown tokens, and used OAuth callback links from superseded ones. (by @kabiirmathur in [#2114](https://github.com/samanhappy/mcphub/pull/2114) · by @samanhappy in [#2118](https://github.com/samanhappy/mcphub/pull/2118) · by @samanhappy in [#2093](https://github.com/samanhappy/mcphub/pull/2093))
- Resolve relative OpenAPI server URLs from the spec location, match HTTP authentication schemes regardless of case and upload optional files as files. (by @socaseinpoint in [#2104](https://github.com/samanhappy/mcphub/pull/2104) · by @kabiirmathur in [#2105](https://github.com/samanhappy/mcphub/pull/2105) · by @socaseinpoint in [#2103](https://github.com/samanhappy/mcphub/pull/2103) · by @dholakashyap in [#2054](https://github.com/samanhappy/mcphub/pull/2054))
- Preserve dots in tool parameter names and handle nullable `"null"` inputs and arrays of objects correctly. (by @pacocartones in [#2053](https://github.com/samanhappy/mcphub/pull/2053) · by @Zhangpingui in [#2110](https://github.com/samanhappy/mcphub/pull/2110))
- Wake idle servers for `prompts/get`, apply short-name prompt settings consistently and validate every server in batch group updates. (by @kabiirmathur in [#2068](https://github.com/samanhappy/mcphub/pull/2068) · by @daTuzzo in [#2069](https://github.com/samanhappy/mcphub/pull/2069) · by @daTuzzo in [#2072](https://github.com/samanhappy/mcphub/pull/2072))
- [Toggle a server](https://docs.mcphub.app/features/cli#servers) without flags and [export settings](https://docs.mcphub.app/features/cli#export) with `mcpServers` at the top level. (by @kresnapandu in [#2102](https://github.com/samanhappy/mcphub/pull/2102) · by @remote-controlled-man in [#2088](https://github.com/samanhappy/mcphub/pull/2088))
- Respect pinned `npx` versions in older cache entries and use Stripe’s hosted MCP endpoint in the Market. (by @BalderSKY in [#2066](https://github.com/samanhappy/mcphub/pull/2066) · by @samanhappy in [#2100](https://github.com/samanhappy/mcphub/pull/2100))

#### 摘要

MCPHub v1.4.4 支持通过分组端点使用上游 Skills，客户端也可以通过 MCP Tasks 跟踪耗时较长的工具调用。**升级前请检查每次连接只能启动一次的命令。** [STDIO 自动协议协商](https://docs.mcphub.app/zh/configuration/mcp-settings#上游协议协商)默认会在会话进程启动前额外启动一个临时探测进程，已有服务器也会采用此行为。请为这类命令设置 `protocolNegotiation: "legacy"` 以跳过探测。

#### 功能

- 分组卡片展示服务器在线情况和各项能力的来源。可为每个分组选择要提供的[上游技能](https://docs.mcphub.app/zh/features/skills#读取上游服务器的技能)，并查看每项技能由哪台服务器提供。 (by @samanhappy in [#2121](https://github.com/samanhappy/mcphub/pull/2121) · by @11113127 in [#2049](https://github.com/samanhappy/mcphub/pull/2049))
- 在支持的共享 STDIO 和 Streamable HTTP 连接上，可查询 [MCP 任务](https://docs.mcphub.app/zh/api-reference/mcp-http#tasks-任务透传)进度、补充输入或取消任务。使用 STDIO 任务时请关闭 `startOnDemand`。 (by @samanhappy in [#2058](https://github.com/samanhappy/mcphub/pull/2058))
- 可为 `/mcp`、`/sse` 和 `/mcp/$smart` 统一配置客户端指令。已有分组与服务器同名时，可选择优先路由到分组。 (by @samanhappy in [#2087](https://github.com/samanhappy/mcphub/pull/2087) · by @samanhappy in [#2082](https://github.com/samanhappy/mcphub/pull/2082))
- 在控制台填写[资源模板](https://docs.mcphub.app/zh/api-reference/servers#浏览上游资源模板)参数，预览生成的 URI 并直接读取资源。 (by @Vikin-A1l in [#2044](https://github.com/samanhappy/mcphub/pull/2044))
- 可从服务器卡片直接查看该服务器的日志，也可在日志页按上游服务器筛选。 (by @techbelievers in [#1873](https://github.com/samanhappy/mcphub/pull/1873) · by @dholakashyap in [#2106](https://github.com/samanhappy/mcphub/pull/2106))
- 分开展示 OAuth 授权状态和连接状态。可选的授权操作已移至服务器菜单。 (by @tanbopiao in [#1812](https://github.com/samanhappy/mcphub/pull/1812) · by @samanhappy in [#2083](https://github.com/samanhappy/mcphub/pull/2083) · by @samanhappy in [#2120](https://github.com/samanhappy/mcphub/pull/2120))
- 可[按已验证的邮箱域名限制 SSO 登录](https://docs.mcphub.app/zh/features/authentication#按邮箱域名限制登录)。禁用密码登录后，系统会保护最后一位可通过 SSO 登录的管理员。没有 `mail` 的账号可使用[自定义 OIDC 邮箱声明](https://docs.mcphub.app/zh/features/authentication#better-auth（github-/-google-/-本地-oidc）)，启用域名限制后仍须验证邮箱。 (by @thangnm93 in [#2080](https://github.com/samanhappy/mcphub/pull/2080) · by @samanhappy in [#2116](https://github.com/samanhappy/mcphub/pull/2116))
- 在 `passthroughHeaders` 中使用 `Source -> Target` 即可[重命名透传请求头](https://docs.mcphub.app/zh/configuration/mcp-settings#服务器配置选项)。 (by @goul4rt in [#1872](https://github.com/samanhappy/mcphub/pull/1872))
- 补全控制台土耳其语翻译，并提供土耳其语 README。 (by @meyiLNET in [#2112](https://github.com/samanhappy/mcphub/pull/2112))
- 市场新增 Grades.com Reviews、Nano Currency (XNO)、nene-video、BulkPublish、Zipline 和 SocialScrape。 (by @mikemelen in [#2085](https://github.com/samanhappy/mcphub/pull/2085) · by @dhyabi2 in [#2084](https://github.com/samanhappy/mcphub/pull/2084) · by @tengbot in [#2095](https://github.com/samanhappy/mcphub/pull/2095) · by @azeemkafridi in [#2089](https://github.com/samanhappy/mcphub/pull/2089) · by @shmuelhizmi in [#2109](https://github.com/samanhappy/mcphub/pull/2109) · by @SocialScrape-Admin in [#2092](https://github.com/samanhappy/mcphub/pull/2092))

#### 修复

- 避免重放可能已执行的 SSE 工具调用，也不会因工具结果中出现 401 而重复调用。 (by @kabiirmathur in [#2067](https://github.com/samanhappy/mcphub/pull/2067) · by @TheViniAlmeida in [#2074](https://github.com/samanhappy/mcphub/pull/2074))
- 重启后首个请求为 GET 时可恢复系统密钥会话。区分 Bearer 令牌权限不足与令牌未匹配，并区分已使用和被新链接替代的 OAuth 回调链接。 (by @kabiirmathur in [#2114](https://github.com/samanhappy/mcphub/pull/2114) · by @samanhappy in [#2118](https://github.com/samanhappy/mcphub/pull/2118) · by @samanhappy in [#2093](https://github.com/samanhappy/mcphub/pull/2093))
- 按 OpenAPI 规范文件的位置解析相对服务器地址，匹配 HTTP 认证方案时忽略大小写，并正确上传可选文件字段。 (by @socaseinpoint in [#2104](https://github.com/samanhappy/mcphub/pull/2104) · by @kabiirmathur in [#2105](https://github.com/samanhappy/mcphub/pull/2105) · by @socaseinpoint in [#2103](https://github.com/samanhappy/mcphub/pull/2103) · by @dholakashyap in [#2054](https://github.com/samanhappy/mcphub/pull/2054))
- 保留工具参数名中的点号，正确处理可空参数中的 `"null"` 和对象数组。 (by @pacocartones in [#2053](https://github.com/samanhappy/mcphub/pull/2053) · by @Zhangpingui in [#2110](https://github.com/samanhappy/mcphub/pull/2110))
- `prompts/get` 可唤醒休眠服务器，提示词列表和服务器信息均应用短名称配置。批量更新分组时逐项校验服务器。 (by @kabiirmathur in [#2068](https://github.com/samanhappy/mcphub/pull/2068) · by @daTuzzo in [#2069](https://github.com/samanhappy/mcphub/pull/2069) · by @daTuzzo in [#2072](https://github.com/samanhappy/mcphub/pull/2072))
- CLI 不带开关参数时可[切换服务器状态](https://docs.mcphub.app/zh/features/cli#servers)，[导出的配置](https://docs.mcphub.app/zh/features/cli#export)将 `mcpServers` 放在顶层。 (by @kresnapandu in [#2102](https://github.com/samanhappy/mcphub/pull/2102) · by @remote-controlled-man in [#2088](https://github.com/samanhappy/mcphub/pull/2088))
- 从旧缓存查找 `npx` 包时匹配指定版本，市场中的 Stripe 条目已指向官方托管的 MCP 端点。 (by @BalderSKY in [#2066](https://github.com/samanhappy/mcphub/pull/2066) · by @samanhappy in [#2100](https://github.com/samanhappy/mcphub/pull/2100))

#### New Contributors

- @TheViniAlmeida made their first contribution in #2074
- @mikemelen made their first contribution in #2085
- @BalderSKY made their first contribution in #2066
- @daTuzzo made their first contribution in #2069
- @dhyabi2 made their first contribution in #2084
- @techbelievers made their first contribution in #1873
- @tengbot made their first contribution in #2095
- @azeemkafridi made their first contribution in #2089
- @shmuelhizmi made their first contribution in #2109
- @meyiLNET made their first contribution in #2112
- @SocialScrape-Admin made their first contribution in #2092
- @socaseinpoint made their first contribution in #2103
- @kresnapandu made their first contribution in #2102
- @Zhangpingui made their first contribution in #2110

#### References

- feat(groups): redesign GroupCard 4-layer MCP 2026 IA and fix GroupForm UX by @samanhappy in https://github.com/samanhappy/mcphub/pull/2121
- fix(ui): move optional OAuth authorization to the server menu by @samanhappy in https://github.com/samanhappy/mcphub/pull/2120
- fix(auth): distinguish bearer scope denials from unmatched tokens by @samanhappy in https://github.com/samanhappy/mcphub/pull/2118
- docs(market): direct server submissions to pull requests by @samanhappy in https://github.com/samanhappy/mcphub/pull/2117
- fix(auth): support a custom OIDC email claim for users without mail by @samanhappy in https://github.com/samanhappy/mcphub/pull/2116
- fix(mcp): restore a system key session when a GET is first after a restart by @kabiirmathur in https://github.com/samanhappy/mcphub/pull/2114
- feat(i18n): complete Turkish (tr) locale, add README.tr.md and locale test by @meyiLNET in https://github.com/samanhappy/mcphub/pull/2112
- fix(params): handle nullable "null" values and object array items by @Zhangpingui in https://github.com/samanhappy/mcphub/pull/2110
- feat(market): add the hosted Zipline MCP server by @shmuelhizmi in https://github.com/samanhappy/mcphub/pull/2109
- feat(dashboard): link server cards to their filtered logs by @dholakashyap in https://github.com/samanhappy/mcphub/pull/2106
- fix(openapi): resolve a relative server address against the spec's folder by @kabiirmathur in https://github.com/samanhappy/mcphub/pull/2105
- fix(openapi): resolve relative server URLs against the spec location by @socaseinpoint in https://github.com/samanhappy/mcphub/pull/2104
- fix(openapi): match HTTP security scheme names case-insensitively by @socaseinpoint in https://github.com/samanhappy/mcphub/pull/2103
- fix(cli): flip the server state when servers toggle has no flag by @kresnapandu in https://github.com/samanhappy/mcphub/pull/2102
- chore: simplify triage label taxonomy by @samanhappy in https://github.com/samanhappy/mcphub/pull/2101
- fix(market): point Stripe entry to hosted MCP endpoint by @samanhappy in https://github.com/samanhappy/mcphub/pull/2100
- feat(market): add nene-video MCP server by @tengbot in https://github.com/samanhappy/mcphub/pull/2095
- fix(oauth): distinguish processed and replaced callback links by @samanhappy in https://github.com/samanhappy/mcphub/pull/2093
- feat: add SocialScrape to the Market catalog by @SocialScrape-Admin in https://github.com/samanhappy/mcphub/pull/2092
- feat(market): add the hosted BulkPublish MCP server by @azeemkafridi in https://github.com/samanhappy/mcphub/pull/2089
- fix(cli): write the settings object when exporting hub configuration by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/2088
- feat(mcp): add configurable instructions for unified endpoints by @samanhappy in https://github.com/samanhappy/mcphub/pull/2087
- feat: add Grades.com Reviews to the Market catalog by @mikemelen in https://github.com/samanhappy/mcphub/pull/2085
- feat(market): add the Nano Currency (XNO) MCP server by @dhyabi2 in https://github.com/samanhappy/mcphub/pull/2084
- fix(oauth): refine authorization evidence and status badges by @samanhappy in https://github.com/samanhappy/mcphub/pull/2083
- feat(routing): allow group preference for existing group and server name collisions by @samanhappy in https://github.com/samanhappy/mcphub/pull/2082
- feat(auth): restrict SSO sign-in to allowed email domains and guard the password-login lock by @thangnm93 in https://github.com/samanhappy/mcphub/pull/2080
- fix(mcp): stop repeating a tool call that reports a 401 in its result by @TheViniAlmeida in https://github.com/samanhappy/mcphub/pull/2074
- fix(groups): validate all server entries in updateGroupServersBatch by @daTuzzo in https://github.com/samanhappy/mcphub/pull/2072
- fix(prompts): resolve bare prompt config in list and servers info by @daTuzzo in https://github.com/samanhappy/mcphub/pull/2069
- fix(mcp): wake sleeping on-demand servers for prompts/get by @kabiirmathur in https://github.com/samanhappy/mcphub/pull/2068
- fix(mcp): stop replaying SSE tool calls that may have already run by @kabiirmathur in https://github.com/samanhappy/mcphub/pull/2067
- fix: match pinned npx versions in legacy cache entries by @BalderSKY in https://github.com/samanhappy/mcphub/pull/2066
- feat(mcp): negotiate modern STDIO and proxy MCP Tasks by @samanhappy in https://github.com/samanhappy/mcphub/pull/2058
- fix(openapi): upload optional file fields as files, not text by @dholakashyap in https://github.com/samanhappy/mcphub/pull/2054
- fix(dashboard): send tool parameters with a dot in the name by @pacocartones in https://github.com/samanhappy/mcphub/pull/2053
- feat(skills): serve member servers' Skills on group routes by @11113127 in https://github.com/samanhappy/mcphub/pull/2049
- feat: browse resource templates and read expanded URIs in the dashboard by @Vikin-A1l in https://github.com/samanhappy/mcphub/pull/2044
- feat(logs): filter the dashboard Logs page by upstream server (#1869) by @techbelievers in https://github.com/samanhappy/mcphub/pull/1873
- feat: support renaming passthrough headers with "Source -> Target" entries by @goul4rt in https://github.com/samanhappy/mcphub/pull/1872
- feat(oauth): report authorizationState separately from connection status (#1801) by @tanbopiao in https://github.com/samanhappy/mcphub/pull/1812
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.4.3...v1.4.4

---

### 1.4.3 (2026-12-28)

#### Summary

MCPHub v1.4.3 introduces route servers that present compatible upstreams behind one tool surface and select a target with `X-MCP-Route`. It adds opt-in OAuth credential hashing and replay protection, resource-update event bridging, richer capability visibility across the dashboard and Market, declarative CIDR synchronization, Korean localization, and 13 new Market servers. The release also improves OpenAPI compliance, route parameter handling, imports, and CLI behavior.

#### Features

- Combine compatible upstreams into a route server, select a member per request with `X-MCP-Route`, and re-check compatibility from the dashboard. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2014
- Reconcile a [declarative upstream CIDR allowlist](https://docs.mcphub.app/configuration/database-configuration#declarative-upstream-cidr-allowlist) at startup with `MCPHUB_SETTINGS_SYNC_ALLOWED_CIDRS=true`. by @vitaliytv in https://github.com/samanhappy/mcphub/pull/1728
- After upgrading every instance, opt in to [SHA-256 hashing of built-in OAuth client secrets and tokens](https://docs.mcphub.app/configuration/replicas#hash-oauth-credentials-after-an-upgrade) for credential storage. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2018
- Revoke the whole OAuth grant family when a refresh token or authorization code is replayed. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2037
- Show upstream App, Skills and Events capabilities on server cards, with read-only Skills and Events catalogs and App markers on tools. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2019
- Show capability badges in Market cards and detail pages, and filter hosted servers by MCP App, Skills or Events. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2035
- Bridge native resource subscriptions to an opt-in [`resource.updated` event](https://docs.mcphub.app/features/group-management#resource-change-notifications) for streaming and Webhook delivery. by @Vikin-A1l in https://github.com/samanhappy/mcphub/pull/2043
- Prioritize connection fields in the server form and collapse optional metadata. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2034
- Add a Korean dashboard locale and Korean README. by @hicucu in https://github.com/samanhappy/mcphub/pull/2075
- Add MartLLM to the local Market catalog. by @al-global-tech in https://github.com/samanhappy/mcphub/pull/2017
- Add Depot to the Market catalog. by @garrett-serviss in https://github.com/samanhappy/mcphub/pull/2025
- Add the ForAgent remote MCP server with OAuth 2.1 personal authorization. by @seankwon816 in https://github.com/samanhappy/mcphub/pull/2029
- Add the hosted whichprogram MCP server to the Market. by @blogmojo in https://github.com/samanhappy/mcphub/pull/2045
- Add Gradually AI Benchmarks to the Market. by @blogmojo in https://github.com/samanhappy/mcphub/pull/2050
- Add the Chroma Audio remote MCP server to the Market. by @haidood in https://github.com/samanhappy/mcphub/pull/2052
- Add Carbium to the Market catalog. by @itsmodsiw in https://github.com/samanhappy/mcphub/pull/2056
- Add the AgentsChat MCP server to the Market. by @swswordholy-tech in https://github.com/samanhappy/mcphub/pull/2060
- Add the hosted Warmr MCP server to the Market. by @krug-mikhail in https://github.com/samanhappy/mcphub/pull/2061
- Add the hosted HaryAI MCP server to the Market. by @sunsiyuan in https://github.com/samanhappy/mcphub/pull/2064
- Add the hosted NeurLead AI CRM and Neuro Home MCP servers to the Market. by @mybotbestagent-maker in https://github.com/samanhappy/mcphub/pull/2071
- Add Studio Router to the Market catalog. by @r-sargento in https://github.com/samanhappy/mcphub/pull/2076

#### Fixes

- Complete route server support across runtime paths. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2030
- Close authorization and re-check gaps for route servers. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2028
- Preserve route servers in templates and support them in batch creation and JSON import. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2036
- Parse OAuth consent resource URLs using public installation URLs and routing rules. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2024
- Keep OAuth credential hashing opt-in for this release so existing replicas can upgrade and roll back before conversion. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2026
- Redeem upstream OAuth callbacks through a live guarded transport. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2041
- Serialize [OpenAPI query objects](https://docs.mcphub.app/api-reference/openapi#tool-execution) using their declared style. by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2031
- Export [tool schemas](https://docs.mcphub.app/api-reference/openapi#tool-conversion-logic) as valid OpenAPI 3.0. by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2032
- Stop double-decoding the server name in OpenAPI routes. by @bdprk in https://github.com/samanhappy/mcphub/pull/2047
- Omit null header arguments from [OpenAPI tool calls](https://docs.mcphub.app/api-reference/openapi#tool-execution). by @kabiirmathur in https://github.com/samanhappy/mcphub/pull/2059
- Stop double-decoding server route parameters. by @bdprk in https://github.com/samanhappy/mcphub/pull/2046
- Stop double-decoding server names when getting prompts. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2039
- Keep group instructions, aliases and pinned tools in exported templates. by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2020
- Connect servers immediately after template import. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2038
- Accept documented server fields in dashboard JSON import. by @dholakashyap in https://github.com/samanhappy/mcphub/pull/2055
- Fill CLI install placeholders and warn when a value is missing. by @pacocartones in https://github.com/samanhappy/mcphub/pull/2010
- Reject `mcphub servers toggle` when both `--on` and `--off` are supplied. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2022
- Honor `--enabled` and `--disabled` when adding a server through the CLI. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2070
- Run full embedding resyncs independently of the user who triggered them. by @samanhappy in https://github.com/samanhappy/mcphub/pull/2033
- Require decimal digits for the discovery `limit` query parameter. by @codedbyroy in https://github.com/samanhappy/mcphub/pull/2051
- Preserve built-in prompt and resource IDs when update bodies include `id`. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2062

#### 摘要

MCPHub v1.4.3 新增路由服务器，可将兼容的上游服务统一为一套工具接口，并通过 `X-MCP-Route` 选择目标。此版本还加入可选的 OAuth 凭据哈希与重放保护、资源更新事件桥接、控制台和市场的能力展示、声明式 CIDR 同步、韩语本地化，以及 13 个新的市场服务器，同时改进 OpenAPI 兼容性、路由参数处理、导入和 CLI 行为。

#### 功能

- 将兼容的上游服务组合为路由服务器，通过 `X-MCP-Route` 按请求选择成员，并可在控制台重新检查兼容性。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2014
- 设置 `MCPHUB_SETTINGS_SYNC_ALLOWED_CIDRS=true` 后，在启动时同步[声明式上游 CIDR 允许列表](https://docs.mcphub.app/zh/configuration/database-configuration#声明式上游-cidr-允许列表)。 by @vitaliytv in https://github.com/samanhappy/mcphub/pull/1728
- 升级所有实例后，可选择将[内置 OAuth 客户端密钥和令牌以 SHA-256 哈希形式存储](https://docs.mcphub.app/zh/configuration/replicas#升级后启用-oauth-凭据哈希)。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2018
- 检测到刷新令牌或授权码重放时，撤销整个 OAuth 授权族。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2037
- 服务器卡片展示上游 App、Skills 和 Events 能力，提供只读 Skills 与 Events 目录，并为相关工具标记 App。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2019
- 市场卡片和详情页展示能力徽章，并支持按 MCP App、Skills 或 Events 筛选托管服务器。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2035
- 将原生资源订阅桥接为可选启用的 [`resource.updated` 事件](https://docs.mcphub.app/zh/features/group-management#资源变更通知)，支持流式和 Webhook 投递。 by @Vikin-A1l in https://github.com/samanhappy/mcphub/pull/2043
- 服务器表单优先展示连接字段，并折叠可选元数据。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2034
- 新增韩语控制台语言及韩语 README。 by @hicucu in https://github.com/samanhappy/mcphub/pull/2075
- 本地市场新增 MartLLM。 by @al-global-tech in https://github.com/samanhappy/mcphub/pull/2017
- 市场新增 Depot。 by @garrett-serviss in https://github.com/samanhappy/mcphub/pull/2025
- 市场新增支持 OAuth 2.1 个人授权的 ForAgent 远程 MCP 服务器。 by @seankwon816 in https://github.com/samanhappy/mcphub/pull/2029
- 市场新增托管的 whichprogram MCP 服务器。 by @blogmojo in https://github.com/samanhappy/mcphub/pull/2045
- 市场新增 Gradually AI Benchmarks。 by @blogmojo in https://github.com/samanhappy/mcphub/pull/2050
- 市场新增 Chroma Audio 远程 MCP 服务器。 by @haidood in https://github.com/samanhappy/mcphub/pull/2052
- 市场新增 Carbium。 by @itsmodsiw in https://github.com/samanhappy/mcphub/pull/2056
- 市场新增 AgentsChat MCP 服务器。 by @swswordholy-tech in https://github.com/samanhappy/mcphub/pull/2060
- 市场新增托管的 Warmr MCP 服务器。 by @krug-mikhail in https://github.com/samanhappy/mcphub/pull/2061
- 市场新增托管的 HaryAI MCP 服务器。 by @sunsiyuan in https://github.com/samanhappy/mcphub/pull/2064
- 市场新增托管的 NeurLead AI CRM 和 Neuro Home MCP 服务器。 by @mybotbestagent-maker in https://github.com/samanhappy/mcphub/pull/2071
- 市场新增 Studio Router。 by @r-sargento in https://github.com/samanhappy/mcphub/pull/2076

#### 修复

- 补齐路由服务器在各运行路径中的支持。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2030
- 修复路由服务器授权和重新检查中的缺口。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2028
- 模板保留路由服务器配置，批量创建和 JSON 导入支持路由服务器。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2036
- 按公开安装地址和路由规则解析 OAuth 同意页的资源 URL。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2024
- 本版本继续默认关闭 OAuth 凭据哈希，便于现有副本在转换前完成升级和回滚。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2026
- 上游 OAuth 回调通过仍有效且受保护的传输完成兑换。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2041
- 按声明的样式序列化 [OpenAPI 查询对象](https://docs.mcphub.app/zh/api-reference/openapi#工具执行)。 by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2031
- 导出的[工具 schema](https://docs.mcphub.app/zh/api-reference/openapi#工具转换逻辑) 符合 OpenAPI 3.0。 by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2032
- OpenAPI 路由不再重复解码服务器名称。 by @bdprk in https://github.com/samanhappy/mcphub/pull/2047
- [OpenAPI 工具调用](https://docs.mcphub.app/zh/api-reference/openapi#工具执行)不再发送值为 null 的请求头参数。 by @kabiirmathur in https://github.com/samanhappy/mcphub/pull/2059
- 服务器路由参数不再被重复解码。 by @bdprk in https://github.com/samanhappy/mcphub/pull/2046
- 获取提示词时不再重复解码服务器名称。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2039
- 导出的模板保留分组说明、别名和固定工具。 by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2020
- 模板导入后立即连接服务器。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2038
- 控制台 JSON 导入接受文档中列出的服务器字段。 by @dholakashyap in https://github.com/samanhappy/mcphub/pull/2055
- CLI 安装时填充占位符，并在缺少值时发出警告。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/2010
- 同时提供 `--on` 和 `--off` 时，`mcphub servers toggle` 会拒绝执行。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2022
- CLI 添加服务器时遵循 `--enabled` 和 `--disabled`。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2070
- 完整嵌入重新同步独立于触发用户运行。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/2033
- 发现接口的 `limit` 查询参数仅接受十进制数字。 by @codedbyroy in https://github.com/samanhappy/mcphub/pull/2051
- 更新请求体包含 `id` 时，保留内置提示词和资源的 ID。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2062

#### New Contributors

- @al-global-tech made their first contribution in #2017
- @garrett-serviss made their first contribution in #2025
- @seankwon816 made their first contribution in #2029
- @itsmodsiw made their first contribution in #2056
- @haidood made their first contribution in #2052
- @blogmojo made their first contribution in #2050
- @swswordholy-tech made their first contribution in #2060
- @krug-mikhail made their first contribution in #2061
- @sunsiyuan made their first contribution in #2064
- @luxiaoyu070 made their first contribution in #2063
- @mybotbestagent-maker made their first contribution in #2071
- @r-sargento made their first contribution in #2076
- @hicucu made their first contribution in #2075
- @kabiirmathur made their first contribution in #2059
- @dholakashyap made their first contribution in #2055

#### References

- fix: add .qoder to .gitignore by @samanhappy in https://github.com/samanhappy/mcphub/pull/2079
- feat: add Studio Router to the Market catalog by @r-sargento in https://github.com/samanhappy/mcphub/pull/2076
- feat(i18n): add Korean locale and README by @hicucu in https://github.com/samanhappy/mcphub/pull/2075
- feat(market): add the hosted NeurLead AI CRM and Neuro Home MCP servers by @mybotbestagent-maker in https://github.com/samanhappy/mcphub/pull/2071
- fix(cli): honor --enabled and --disabled when adding a server by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2070
- feat(market): add the hosted HaryAI MCP server by @sunsiyuan in https://github.com/samanhappy/mcphub/pull/2064
- docs: restore the Local Development link in the README by @luxiaoyu070 in https://github.com/samanhappy/mcphub/pull/2063
- fix(builtin): keep prompt and resource ids when an update body includes id by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2062
- feat(market): add the hosted Warmr MCP server by @krug-mikhail in https://github.com/samanhappy/mcphub/pull/2061
- feat(market): add AgentsChat MCP server by @swswordholy-tech in https://github.com/samanhappy/mcphub/pull/2060
- fix(openapi): leave out header arguments sent as null by @kabiirmathur in https://github.com/samanhappy/mcphub/pull/2059
- feat: add Carbium to the Market catalog by @itsmodsiw in https://github.com/samanhappy/mcphub/pull/2056
- fix(dashboard): accept documented server fields in JSON import by @dholakashyap in https://github.com/samanhappy/mcphub/pull/2055
- feat(market): add Chroma Audio remote MCP server by @haidood in https://github.com/samanhappy/mcphub/pull/2052
- fix(discovery): require decimal digits for limit query param by @codedbyroy in https://github.com/samanhappy/mcphub/pull/2051
- feat(market): add Gradually AI Benchmarks by @blogmojo in https://github.com/samanhappy/mcphub/pull/2050
- fix(controllers): stop double-decoding serverName route param in openApiController by @bdprk in https://github.com/samanhappy/mcphub/pull/2047
- fix(controllers): stop double-decoding route params in serverController by @bdprk in https://github.com/samanhappy/mcphub/pull/2046
- feat(market): add the hosted whichprogram MCP server by @blogmojo in https://github.com/samanhappy/mcphub/pull/2045
- feat(events): bridge native resource updates to opt-in resource.updated event by @Vikin-A1l in https://github.com/samanhappy/mcphub/pull/2043
- fix(oauth): redeem upstream callbacks with a live guarded transport by @samanhappy in https://github.com/samanhappy/mcphub/pull/2041
- fix(prompts): stop decoding the server name a second time when getting a prompt by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2039
- fix: connect servers after a template import by @samanhappy in https://github.com/samanhappy/mcphub/pull/2038
- feat(oauth): revoke grant family on refresh-token reuse and code replay by @samanhappy in https://github.com/samanhappy/mcphub/pull/2037
- fix: support route servers in templates, batch creation and JSON import (#1961) by @samanhappy in https://github.com/samanhappy/mcphub/pull/2036
- feat(market): surface capability badges and filter in market by @samanhappy in https://github.com/samanhappy/mcphub/pull/2035
- refactor(ui): prioritize connection fields and collapse optional server metadata by @samanhappy in https://github.com/samanhappy/mcphub/pull/2034
- fix: run full embedding resyncs independently of the triggering user by @samanhappy in https://github.com/samanhappy/mcphub/pull/2033
- fix(openapi): export tool schemas that are valid OpenAPI 3.0 by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2032
- fix(openapi): send query objects in the declared style by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2031
- fix: complete route server support across runtime paths (#1961) by @samanhappy in https://github.com/samanhappy/mcphub/pull/2030
- Add ForAgent remote MCP server (OAuth 2.1 personal authorization) by @seankwon816 in https://github.com/samanhappy/mcphub/pull/2029
- fix: close route server authorization and re-check gaps (#1961) by @samanhappy in https://github.com/samanhappy/mcphub/pull/2028
- docs(agents): add upgrade compatibility principles by @samanhappy in https://github.com/samanhappy/mcphub/pull/2027
- fix(oauth): make hashed credential storage opt-in for one release by @samanhappy in https://github.com/samanhappy/mcphub/pull/2026
- feat: add Depot to the Market catalog by @garrett-serviss in https://github.com/samanhappy/mcphub/pull/2025
- fix(oauth): align consent resource parsing with public URLs and routing by @samanhappy in https://github.com/samanhappy/mcphub/pull/2024
- fix(cli): reject servers toggle when both --on and --off are set by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2022
- fix(templates): keep group instructions, aliases and pinned tools in exported templates by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2020
- feat(dashboard): surface upstream skills, events and app capabilities by @samanhappy in https://github.com/samanhappy/mcphub/pull/2019
- feat(oauth): store OAuth tokens and client secrets hashed at rest by @samanhappy in https://github.com/samanhappy/mcphub/pull/2018
- feat: add MartLLM to the local Market catalog by @al-global-tech in https://github.com/samanhappy/mcphub/pull/2017
- feat: add route server type with X-MCP-Route header selection (#1961) by @samanhappy in https://github.com/samanhappy/mcphub/pull/2014
- fix(cli): fill placeholders in install and warn about those without a value by @pacocartones in https://github.com/samanhappy/mcphub/pull/2010
- feat: support declarative upstream CIDR allowlists by @vitaliytv in https://github.com/samanhappy/mcphub/pull/1728
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.4.2...v1.4.3

---

### 1.4.2 (2026-12-25)

#### Summary

MCPHub v1.4.2 lets clients follow resource updates and resume tool calls that need user input. Administrators can control individual events per server and preview credential encryption before changing stored data. Scripts can now detect tool failures from the CLI exit code.

#### Features

- Choose which [MCP events](https://docs.mcphub.app/features/group-management#mcp-events) each upstream exposes across groups. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1955
- Forward native resource subscriptions and update notifications to MCP clients. by @Vikin-A1l in https://github.com/samanhappy/mcphub/pull/1965
- Let [stateless clients](https://docs.mcphub.app/api-reference/mcp-http#stateless-clients-2026-07-28) answer a tool’s form and resume the call. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1959
- [Encrypt existing server secrets](https://docs.mcphub.app/features/cli#encrypt-existing-server-secrets) in a settings file or PostgreSQL. Add `--dry-run` to preview changes. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1957
- Sync [user groups](https://docs.mcphub.app/configuration/database-configuration#declarative-user-groups) by name in both database sync modes. Omitting a group leaves it intact. by @TheNetherWatcher in https://github.com/samanhappy/mcphub/pull/1940
- Disable automatic OAuth discovery for individual servers. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1974
- Use `BASE_PATH` for OAuth routes and discovery when serving MCPHub under a subpath. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1975
- Add Health Vietnam MCP to the Market. by @pluginmd in https://github.com/samanhappy/mcphub/pull/1844
- Add ImagineArt MCP to the Market. by @sx4im in https://github.com/samanhappy/mcphub/pull/1945
- Add Magic Hour to the Market. by @runshouse in https://github.com/samanhappy/mcphub/pull/1947
- Add SEO·AEO·GEO to the Market. by @aalhadc in https://github.com/samanhappy/mcphub/pull/1948
- Add Claude-Mem MCP to the Market. by @ajsai47 in https://github.com/samanhappy/mcphub/pull/1949
- Add Dropify to the Market. by @xozxro in https://github.com/samanhappy/mcphub/pull/1964
- Add QuestionPunk to the Market. by @livejake in https://github.com/samanhappy/mcphub/pull/1969
- Add Publora to the Market. by @publora-team in https://github.com/samanhappy/mcphub/pull/1963
- Add battle.training to the Market. by @bergvictor in https://github.com/samanhappy/mcphub/pull/1976
- Add OpenAgentForum to the Market. by @bergvictor in https://github.com/samanhappy/mcphub/pull/1977
- Add ExhibitView Legaltech Intelligence to the Market. by @exhibitview-net in https://github.com/samanhappy/mcphub/pull/1979
- Add FeedMCP to the Market. by @xiaoming-student in https://github.com/samanhappy/mcphub/pull/1987
- Add SeedTopic to the Market. by @Pocketaigc in https://github.com/samanhappy/mcphub/pull/1842
- Add Roam Virtual Office to the Market. by @mnm364 in https://github.com/samanhappy/mcphub/pull/1998
- Add EU Procurement/Brreg, Global SEC/FDA/Trials, Nordic Tender Dossiers (x402) to the Market. by @bergvictor in https://github.com/samanhappy/mcphub/pull/1993
- Add vimplement-mcp-toolkit to the Market. by @bergvictor in https://github.com/samanhappy/mcphub/pull/2008

#### Fixes

- Encrypt shared upstream OAuth credentials at rest when credential encryption is configured. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1956
- Prompt for authorization again when an access token expires without a refresh token. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1997
- Expose [globally published Skills](https://docs.mcphub.app/features/skills#import-and-publish) as tools on ungrouped routes. by @adriansliacky in https://github.com/samanhappy/mcphub/pull/1939
- Keep global sessions usable when Skills storage denies access. by @bdprk in https://github.com/samanhappy/mcphub/pull/1941
- Return a nonzero exit code when `mcphub call` reports a tool failure. by @abhiishek-sharma in https://github.com/samanhappy/mcphub/pull/1985
- Print structured CLI results even when text content is empty. by @yunfeizhu in https://github.com/samanhappy/mcphub/pull/1984
- Show failed runs and structured-only results in the dashboard. by @pacocartones in https://github.com/samanhappy/mcphub/pull/1999
- Omit untouched optional numeric fields from tool calls. by @pacocartones in https://github.com/samanhappy/mcphub/pull/2000
- Preserve the full integer entered in the tool form. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2013
- Preserve 64-bit IDs in OpenAPI and GraphQL JSON responses. by @jaeminbird in https://github.com/samanhappy/mcphub/pull/2005
- Display GraphQL server errors on HTTP 4xx responses. by @jaeminbird in https://github.com/samanhappy/mcphub/pull/2006
- Install hosted HTTP servers from the Market via the CLI. by @pacocartones in https://github.com/samanhappy/mcphub/pull/2002
- Keep credential placeholders and session settings in exported templates. by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2012
- Exclude stale tools from smart routing search results. by @animatorluffy in https://github.com/samanhappy/mcphub/pull/2016
- Use Node.js for [Docker health checks](https://docs.mcphub.app/configuration/docker-setup#docker-health-checks) so the examples work without wget. by @pacocartones in https://github.com/samanhappy/mcphub/pull/2009
- List the available types when an installation type does not exist. by @pacocartones in https://github.com/samanhappy/mcphub/pull/2011
- Ignore a malformed limit instead of truncating it. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2007
- Convert boolean exclusive bounds in imported schemas. by @zuraiz-anjum in https://github.com/samanhappy/mcphub/pull/2004
- Reject malformed pagination parameters on the server list endpoint. by @codedbyroy in https://github.com/samanhappy/mcphub/pull/2003
- Fix Compose examples that mount missing files. by @pacocartones in https://github.com/samanhappy/mcphub/pull/2001
- Keep the cached snapshot if discovery refresh fails during a tool call. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1996
- Show counts by category and keep the Market total unchanged when filtering. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1995
- Ignore malformed pool and retry env values instead of using parseInt. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1991
- Count and announce the search matches of omitted files. by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/1990
- Keep a long line within the output token budget. by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/1989
- Keep changed diff lines whose text starts with + or -. by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/1988
- Join pipe- and space-delimited query arrays. by @abhiishek-sharma in https://github.com/samanhappy/mcphub/pull/1982
- Call an operation on its own or its path's server. by @abhiishek-sharma in https://github.com/samanhappy/mcphub/pull/1981
- Reject invalid pagination parameters on the activity endpoint. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1980
- Prevent browser credential autofill on non-login secret forms. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1972
- Cancel SSE fetches when the transport signal is already aborted. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1966
- Parse JSON responses labelled as text. by @jaeminbird in https://github.com/samanhappy/mcphub/pull/1962
- Use the default interval when keepAliveInterval is not positive. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1960
- Record the stdio process tree before shutting down a replaced server instance. by @bdprk in https://github.com/samanhappy/mcphub/pull/1958
- Send request bodies declared with a +json media type. by @Bungic in https://github.com/samanhappy/mcphub/pull/1954
- Bump axios from 1.20.0 to 1.21.0. by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1953
- Bump hono from 4.13.16 to 4.13.26. by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1952
- Bump better-auth from 1.7.7 to 1.7.16. by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1950
- Let log and skill file viewers fill the viewport. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1944
- Invalidate inherited keyed-lock reentry when outer holder releases. by @bdprk in https://github.com/samanhappy/mcphub/pull/1943
- Keep the activity table and its View button within the viewport. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1932
- Keep non-object JSON strings unchanged for object parameters. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1760
- Report disabled discovery instead of "Server not found" or a raw 404. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1743

#### 摘要

MCPHub v1.4.2 支持客户端订阅资源更新，并在用户填写表单后继续调用工具。管理员可以按服务器逐项控制事件，也可以在加密已有凭据前预览变更。自动化脚本现在可通过 CLI 退出码判断工具是否执行失败。

#### 功能

- 按上游服务器控制各组可用的 [MCP 事件](https://docs.mcphub.app/zh/features/group-management#mcp-events)。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1955
- 转发原生资源订阅请求及资源更新通知。 by @Vikin-A1l in https://github.com/samanhappy/mcphub/pull/1965
- 支持[无状态客户端](https://docs.mcphub.app/zh/api-reference/mcp-http#无状态客户端（2026-07-28）)填写工具请求的表单并继续调用。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1959
- 支持[批量加密已有服务器凭据](https://docs.mcphub.app/zh/features/cli#批量加密历史服务凭据)，可用 `--dry-run` 预览配置文件或 PostgreSQL 中待处理的字段。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1957
- 两种数据库同步模式都可按名称同步[用户组](https://docs.mcphub.app/zh/configuration/database-configuration#声明式用户组)，配置中省略的组会保留。 by @TheNetherWatcher in https://github.com/samanhappy/mcphub/pull/1940
- 可单独关闭某台服务器的 OAuth 自动发现。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1974
- 部署在子路径时，OAuth 路由和发现地址遵循 `BASE_PATH`。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1975
- 市场新增 Health Vietnam MCP。 by @pluginmd in https://github.com/samanhappy/mcphub/pull/1844
- 市场新增 ImagineArt MCP。 by @sx4im in https://github.com/samanhappy/mcphub/pull/1945
- 市场新增 Magic Hour。 by @runshouse in https://github.com/samanhappy/mcphub/pull/1947
- 市场新增 SEO·AEO·GEO。 by @aalhadc in https://github.com/samanhappy/mcphub/pull/1948
- 市场新增 Claude-Mem MCP。 by @ajsai47 in https://github.com/samanhappy/mcphub/pull/1949
- 市场新增 Dropify。 by @xozxro in https://github.com/samanhappy/mcphub/pull/1964
- 市场新增 QuestionPunk。 by @livejake in https://github.com/samanhappy/mcphub/pull/1969
- 市场新增 Publora。 by @publora-team in https://github.com/samanhappy/mcphub/pull/1963
- 市场新增 battle.training。 by @bergvictor in https://github.com/samanhappy/mcphub/pull/1976
- 市场新增 OpenAgentForum。 by @bergvictor in https://github.com/samanhappy/mcphub/pull/1977
- 市场新增 ExhibitView Legaltech Intelligence。 by @exhibitview-net in https://github.com/samanhappy/mcphub/pull/1979
- 市场新增 FeedMCP。 by @xiaoming-student in https://github.com/samanhappy/mcphub/pull/1987
- 市场新增 SeedTopic。 by @Pocketaigc in https://github.com/samanhappy/mcphub/pull/1842
- 市场新增 Roam Virtual Office。 by @mnm364 in https://github.com/samanhappy/mcphub/pull/1998
- 市场新增 EU Procurement/Brreg, Global SEC/FDA/Trials, Nordic Tender Dossiers (x402)。 by @bergvictor in https://github.com/samanhappy/mcphub/pull/1993
- 市场新增 vimplement-mcp-toolkit。 by @bergvictor in https://github.com/samanhappy/mcphub/pull/2008

#### 修复

- 启用凭据加密后，共享的上游 OAuth 凭据会加密存储。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1956
- 访问令牌过期且没有刷新令牌时，提示重新授权。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1997
- 在未指定分组的路由上将[全局发布的技能](https://docs.mcphub.app/zh/features/skills#导入和发布)作为工具提供。 by @adriansliacky in https://github.com/samanhappy/mcphub/pull/1939
- 技能存储拒绝访问时，全局会话仍可使用。 by @bdprk in https://github.com/samanhappy/mcphub/pull/1941
- 工具执行失败时，`mcphub call` 返回非零退出码。 by @abhiishek-sharma in https://github.com/samanhappy/mcphub/pull/1985
- 即使文本内容为空，CLI 也会输出结构化结果。 by @yunfeizhu in https://github.com/samanhappy/mcphub/pull/1984
- 控制台正确标记失败的调用，并显示仅含结构化数据的结果。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1999
- 调用工具时不再把未填写的可选数字字段作为 0 发送。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/2000
- 工具表单保留输入的完整整数。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2013
- 保留 OpenAPI 和 GraphQL JSON 响应中 64 位 ID 的精度。 by @jaeminbird in https://github.com/samanhappy/mcphub/pull/2005
- 收到 HTTP 4xx 响应时显示 GraphQL 服务端返回的错误。 by @jaeminbird in https://github.com/samanhappy/mcphub/pull/2006
- 修复通过 CLI 安装市场中托管 HTTP 服务的问题。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/2002
- 导出的模板保留凭据占位符和会话设置。 by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2012
- 智能路由搜索会排除服务器已不再提供的工具。 by @animatorluffy in https://github.com/samanhappy/mcphub/pull/2016
- [Docker 健康检查](https://docs.mcphub.app/zh/configuration/docker-setup#docker-健康检查)示例改用镜像自带的 Node.js，消除对 wget 的依赖。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/2009
- 安装类型不存在时列出可用类型。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/2011
- 忽略格式错误的发现结果数量上限。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2007
- 导入 OpenAPI 时转换布尔形式的排他边界。 by @zuraiz-anjum in https://github.com/samanhappy/mcphub/pull/2004
- 服务器列表拒绝格式错误的分页参数。 by @codedbyroy in https://github.com/samanhappy/mcphub/pull/2003
- 修正 Compose 示例中挂载不存在文件的问题。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/2001
- 调用期间刷新服务发现失败时保留缓存快照。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1996
- 市场显示各分类数量，筛选时保留全部服务总数。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1995
- 忽略格式错误的数据库连接池和重试环境变量。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1991
- 压缩搜索输出时统计并提示省略文件中的匹配数。 by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/1990
- 压缩超长单行时遵守输出令牌预算。 by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/1989
- 保留内容以加号或减号开头的差异行。 by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/1988
- 按 OpenAPI 声明用竖线或空格拼接查询数组。 by @abhiishek-sharma in https://github.com/samanhappy/mcphub/pull/1982
- 优先使用 OpenAPI 操作或路径指定的服务器。 by @abhiishek-sharma in https://github.com/samanhappy/mcphub/pull/1981
- 活动列表拒绝无效分页参数。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1980
- 防止浏览器在非登录表单中自动填入登录凭据。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1972
- 传输信号已中止时取消 SSE 请求。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1966
- 解析误标为文本的 JSON 响应。 by @jaeminbird in https://github.com/samanhappy/mcphub/pull/1962
- 保活间隔非正时使用默认值。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1960
- 关闭被替换的 stdio 实例前记录进程树。 by @bdprk in https://github.com/samanhappy/mcphub/pull/1958
- 发送媒体类型以 +json 结尾的 OpenAPI 请求体。 by @Bungic in https://github.com/samanhappy/mcphub/pull/1954
- 将 axios 升级至 1.21.0。 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1953
- 将 hono 升级至 4.13.26。 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1952
- 将 better-auth 升级至 1.7.16。 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1950
- 日志和技能文件查看器可充分利用视口空间。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1944
- 外层持有者释放锁后使继承的重入权限失效。 by @bdprk in https://github.com/samanhappy/mcphub/pull/1943
- 确保活动表格与查看按钮保持在视口内。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1932
- 对象参数中的非对象 JSON 字符串保持原样。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1760
- 发现功能关闭时，CLI 明确提示原因。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1743

#### New Contributors

- @adriansliacky made their first contribution in #1939
- @TheNetherWatcher made their first contribution in #1940
- @pluginmd made their first contribution in #1844
- @sx4im made their first contribution in #1945
- @runshouse made their first contribution in #1947
- @aalhadc made their first contribution in #1948
- @ajsai47 made their first contribution in #1949
- @Bungic made their first contribution in #1954
- @xozxro made their first contribution in #1964
- @livejake made their first contribution in #1969
- @publora-team made their first contribution in #1963
- @bergvictor made their first contribution in #1976
- @exhibitview-net made their first contribution in #1979
- @xiaoming-student made their first contribution in #1987
- @Pocketaigc made their first contribution in #1842
- @abhiishek-sharma made their first contribution in #1981
- @Ishaan3H made their first contribution in #1988
- @mnm364 made their first contribution in #1998
- @Vikin-A1l made their first contribution in #1965
- @codedbyroy made their first contribution in #2003
- @zuraiz-anjum made their first contribution in #2004
- @animatorluffy made their first contribution in #2016

#### References

- fix(smart-routing): drop search hits missing from the server's tool list by @animatorluffy in https://github.com/samanhappy/mcphub/pull/2016
- fix(dashboard): keep the full integer entered in the tool form by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2013
- fix(templates): keep credential slots and session settings in exported templates by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/2012
- fix(discovery): list the available types when an installation type does not exist by @pacocartones in https://github.com/samanhappy/mcphub/pull/2011
- docs(docker): use node in the health checks, the image has no wget by @pacocartones in https://github.com/samanhappy/mcphub/pull/2009
- feat(market): add vimplement-mcp-toolkit hosted Streamable HTTP server by @bergvictor in https://github.com/samanhappy/mcphub/pull/2008
- fix(discovery): ignore a malformed limit instead of truncating it by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/2007
- fix(graphql): show the server's errors when a request fails with a 4xx by @jaeminbird in https://github.com/samanhappy/mcphub/pull/2006
- fix: keep 64-bit IDs intact in OpenAPI and GraphQL JSON responses by @jaeminbird in https://github.com/samanhappy/mcphub/pull/2005
- fix(openapi): convert boolean exclusive bounds in imported schemas by @zuraiz-anjum in https://github.com/samanhappy/mcphub/pull/2004
- fix(servers): reject malformed page and limit query values by @codedbyroy in https://github.com/samanhappy/mcphub/pull/2003
- fix(cli): install hosted (HTTP) servers from the marketplace by @pacocartones in https://github.com/samanhappy/mcphub/pull/2002
- docs(docker): fix Compose examples that mount missing files by @pacocartones in https://github.com/samanhappy/mcphub/pull/2001
- fix(dashboard): stop sending 0 for optional numbers left untouched in the tool form by @pacocartones in https://github.com/samanhappy/mcphub/pull/2000
- fix(dashboard): show a failed tool run as failed and print structured-only results by @pacocartones in https://github.com/samanhappy/mcphub/pull/1999
- feat: add Roam Virtual Office to the Market catalog by @mnm364 in https://github.com/samanhappy/mcphub/pull/1998
- fix: prompt OAuth re-authorization when access token expires without refresh token by @samanhappy in https://github.com/samanhappy/mcphub/pull/1997
- fix: keep cached snapshot on modern invoke discovery refresh failure by @samanhappy in https://github.com/samanhappy/mcphub/pull/1996
- fix(frontend): keep Market All count unfiltered and show per-category counts by @samanhappy in https://github.com/samanhappy/mcphub/pull/1995
- refactor(market): split servers.json into per-server files with build aggregation and catalog CI by @samanhappy in https://github.com/samanhappy/mcphub/pull/1994
- feat: add 3 hosted x402 MCP servers (EU Procurement/Brreg, Global SEC/FDA/Trials, Nordic Tender Dossiers) by @bergvictor in https://github.com/samanhappy/mcphub/pull/1993
- fix(db): ignore malformed pool and retry env values instead of using parseInt by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1991
- fix(compression): count and announce the search matches of omitted files by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/1990
- fix(compression): keep a long line within the output token budget by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/1989
- fix(compression): keep changed diff lines whose text starts with + or - by @Ishaan3H in https://github.com/samanhappy/mcphub/pull/1988
- feat: add FeedMCP to servers.json by @xiaoming-student in https://github.com/samanhappy/mcphub/pull/1987
- fix(cli): exit non-zero when `mcphub call` reports a failed tool by @abhiishek-sharma in https://github.com/samanhappy/mcphub/pull/1985
- fix(cli): print structured tool results when content is empty by @yunfeizhu in https://github.com/samanhappy/mcphub/pull/1984
- fix(openapi): join pipe- and space-delimited query arrays by @abhiishek-sharma in https://github.com/samanhappy/mcphub/pull/1982
- fix(openapi): call an operation on its own or its path's server by @abhiishek-sharma in https://github.com/samanhappy/mcphub/pull/1981
- fix(activity): reject invalid page and limit instead of using defaults by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1980
- feat: add ExhibitView Legaltech Intelligence to servers.json by @exhibitview-net in https://github.com/samanhappy/mcphub/pull/1979
- feat: add OpenAgentForum MCP server to servers.json by @bergvictor in https://github.com/samanhappy/mcphub/pull/1977
- feat: add battle.training MCP server to servers.json by @bergvictor in https://github.com/samanhappy/mcphub/pull/1976
- feat: support BASE_PATH for OAuth routes and path-aware discovery by @samanhappy in https://github.com/samanhappy/mcphub/pull/1975
- feat: allow disabling OAuth discovery per server (#1971) by @samanhappy in https://github.com/samanhappy/mcphub/pull/1974
- fix(frontend): prevent browser credential autofill on non-login secret forms by @samanhappy in https://github.com/samanhappy/mcphub/pull/1972
- feat: add QuestionPunk to the local Market catalog by @livejake in https://github.com/samanhappy/mcphub/pull/1969
- fix(mcp): cancel SSE fetches when the transport signal is already aborted by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1966
- feat(mcp): forward native resource subscriptions and update notifications by @Vikin-A1l in https://github.com/samanhappy/mcphub/pull/1965
- Add Dropify MCP server by @xozxro in https://github.com/samanhappy/mcphub/pull/1964
- feat: add Publora MCP server to servers.json by @publora-team in https://github.com/samanhappy/mcphub/pull/1963
- fix(openapi): parse JSON responses labelled as text by @jaeminbird in https://github.com/samanhappy/mcphub/pull/1962
- fix(keep-alive): use the default interval when keepAliveInterval is not positive by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1960
- feat: forward form elicitation to stateless MCP clients by @samanhappy in https://github.com/samanhappy/mcphub/pull/1959
- fix(lifecycle): capture stdio process tree before closing superseded spawn runtime by @bdprk in https://github.com/samanhappy/mcphub/pull/1958
- feat(cli): encrypt existing server secrets with a dry-run preview by @samanhappy in https://github.com/samanhappy/mcphub/pull/1957
- fix(oauth): encrypt shared upstream credentials at rest by @samanhappy in https://github.com/samanhappy/mcphub/pull/1956
- feat: control individual MCP events per upstream server by @samanhappy in https://github.com/samanhappy/mcphub/pull/1955
- fix(openapi): send request bodies declared with a +json media type by @Bungic in https://github.com/samanhappy/mcphub/pull/1954
- chore(deps): bump axios from 1.20.0 to 1.21.0 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1953
- chore(deps): bump hono from 4.13.16 to 4.13.26 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1952
- chore(deps): bump better-auth from 1.7.7 to 1.7.16 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1950
- feat: add Claude-Mem MCP to servers.json by @ajsai47 in https://github.com/samanhappy/mcphub/pull/1949
- feat: add SEO·AEO·GEO to servers.json by @aalhadc in https://github.com/samanhappy/mcphub/pull/1948
- feat: add Magic Hour to the local Market catalog by @runshouse in https://github.com/samanhappy/mcphub/pull/1947
- feat(market): add ImagineArt MCP to the local catalog by @sx4im in https://github.com/samanhappy/mcphub/pull/1945
- fix(dashboard): let log and skill file viewers fill the viewport by @samanhappy in https://github.com/samanhappy/mcphub/pull/1944
- fix(lock): invalidate inherited keyed-lock reentry when outer holder releases by @bdprk in https://github.com/samanhappy/mcphub/pull/1943
- test: fix group scope and file staging CI failures by @samanhappy in https://github.com/samanhappy/mcphub/pull/1942
- fix(skills): keep global MCP sessions usable when Skills storage denies access by @bdprk in https://github.com/samanhappy/mcphub/pull/1941
- feat: reconcile userGroups in settings sync (#1823) by @TheNetherWatcher in https://github.com/samanhappy/mcphub/pull/1940
- fix(skills): expose global Skills as MCP tools on ungrouped routes by @adriansliacky in https://github.com/samanhappy/mcphub/pull/1939
- fix(dashboard): keep activity table and view action within viewport by @samanhappy in https://github.com/samanhappy/mcphub/pull/1932
- docs: add Arabic README (README.ar.md) by @moamen-ui in https://github.com/samanhappy/mcphub/pull/1917
- feat: add Health Vietnam MCP to the local Market catalog by @pluginmd in https://github.com/samanhappy/mcphub/pull/1844
- feat: add SeedTopic MCP to the local Market catalog by @Pocketaigc in https://github.com/samanhappy/mcphub/pull/1842
- fix(openapi): keep non-object JSON strings unchanged for object parameters by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1760
- fix(cli): report disabled discovery instead of "Server not found" or a raw 404 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1743
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.4.1...v1.4.2

---

### 1.4.1 (2026-12-21)

#### Summary

MCPHub v1.4.1 refines the [private Git plugin marketplace](https://docs.mcphub.app/features/skills#publish-directly-to-git) for Claude Code and Codex with OAuth-first setup, HTTP proxy support, and existing-branch adoption, adds upstream tool attribution to logs, expands the Market catalog, and hardens security and rolling-upgrade reliability across OAuth, SSRF, CORS, OpenAPI, and PostgreSQL deployments.

#### Features

- [Direct Git publishing](https://docs.mcphub.app/features/skills#publish-directly-to-git) now supports adopting an existing remote branch, configuring an HTTP(S) proxy under **Settings → Install & Maintenance**, and reusing saved tokens when updating a target. Newly imported Skills default to enabled while staying unpublished until linked. (#1908, #1909, #1929)
- [Claude Code and Codex marketplace plugins](https://docs.mcphub.app/features/skills#git-marketplace-for-claude-code-and-codex) now prefer OAuth when OAuth Server and public dynamic registration are enabled with the standard `Authorization` header, omitting static environment credentials. Republish existing Git marketplaces and refresh installed plugins to pick up the change. (#1930)
- Log entries written during upstream tool calls now include `toolName` in [`GET /api/logs`](https://docs.mcphub.app/api-reference/logs#get-all-logs) and the live log stream, making it easier to trace activity and `stdio` stderr output back to individual tools. (#1876)
- The local Market catalog adds Mint, TranscriptFetch, Bitpont MCP, and Fax for Agents. (#1900, #1923–#1925)

#### Fixes

- Preserved legacy settings columns during [rolling PostgreSQL upgrades](https://docs.mcphub.app/configuration/replicas#prepare-once-then-serve) so mixed v1.3.x and v1.4.x replicas and rollbacks stay compatible, and normalized invalid retry options in `withDbRetry`. (#1899, #1911)
- Improved [upstream OAuth discovery](https://docs.mcphub.app/features/oauth#when-mcphub-switches-to-oauth) by parsing RFC 9728 `resource_metadata` in `WWW-Authenticate` headers, enforcing HTTP(S) redirect URIs without fragments while preserving base subpaths, and rejecting raw braces in resource URIs. (#1894, #1913, #1918)
- Hardened SSRF, CORS, authentication, credentials, OpenAPI, cache, group, and registry validation: stripped auth headers on cross-origin redirects, blocked IPv4 multicast/reserved ranges, enforced strict HTTP(S) origins and `Host` checks, guarded prototype lookups, tightened `npx`/`uvx` and base64 validation, and rejected conflicting server names or invalid pagination limits. (#1892, #1893, #1895–#1897, #1906, #1907, #1915, #1916)
- Fixed runtime edge cases across MCP, OpenAPI, and embeddings: kept on-demand servers alive during `prompts/get`, ignored stale keepalive health checks after interval cleanup, avoided passing literal `'undefined'` as `PATH` for `stdio` servers, stopped misclassifying UTF-16 OpenAPI error responses as binary, avoided coercing values when `anyOf` includes `true`, and preserved literal special token markers during GPT token truncation. (#1901, #1902, #1905, #1919, #1921, #1928)
- Fixed [CLI flag parsing](https://docs.mcphub.app/features/cli#global-options) to stop parsing options after `--` and hardened profile store credential isolation. Contained dashboard scrolling on narrow layouts, clarified Git marketplace configuration errors, and bumped `vite` to `6.4.6`. (#1898, #1914, #1920, #1929, #1931)

#### 摘要

MCPHub v1.4.1 改进了面向 Claude Code 和 Codex 的[私有 Git 插件市场](https://docs.mcphub.app/zh/features/skills#一键发布到-git)，新增 OAuth 优先接入、HTTP 代理配置和接管已有分支的能力；为日志增加上游工具归属，扩充市场目录，并加固了 OAuth、SSRF、CORS、OpenAPI 和 PostgreSQL 滚动升级的安全性与稳定性。

#### 功能

- [一键发布到 Git](https://docs.mcphub.app/zh/features/skills#一键发布到-git) 支持接管已有远端分支、在**设置 → 安装与维护**中配置 HTTP(S) 代理，以及修改同一仓库目标时复用已保存的访问令牌。新导入的 Skills 默认设为启用状态，关联到分组后即可生效。 (#1908, #1909, #1929)
- 当启用 OAuth Server、公开动态注册并使用标准 `Authorization` 头时，[Claude Code 和 Codex 插件市场](https://docs.mcphub.app/zh/features/skills#claude-code-和-codex-的-git-插件市场)优先使用 OAuth，不再要求静态环境变量凭据。已有 Git 市场需重新发布并在客户端刷新插件以生效。 (#1930)
- 上游工具调用期间产生的日志现在会在 [`GET /api/logs`](https://docs.mcphub.app/zh/api-reference/logs#获取所有日志) 和实时日志流中附带 `toolName`，便于将活动记录和 `stdio` 标准错误输出定位到具体工具。 (#1876)
- 本地市场目录新增 Mint、TranscriptFetch、Bitpont MCP 和 Fax for Agents。 (#1900, #1923–#1925)

#### 修复

- 在 [PostgreSQL 滚动升级](https://docs.mcphub.app/zh/configuration/replicas#先准备数据库，再启动副本)期间保留旧版设置列，确保 v1.3.x 与 v1.4.x 混合副本及回滚兼容，并规范化 `withDbRetry` 中的无效重试参数。 (#1899, #1911)
- 改进[上游 OAuth 自动发现](https://docs.mcphub.app/zh/features/oauth#mcphub-何时启用-oauth)：支持解析 `WWW-Authenticate` 头中的 RFC 9728 `resource_metadata`，强制 HTTP(S) 重定向地址不含 fragment 并保留部署子路径，以及拒绝资源 URI 中的原始花括号。 (#1894, #1913, #1918)
- 加固 SSRF、CORS、认证、凭据、OpenAPI、缓存、分组和注册表校验：跨域重定向时剥离认证头，拦截 IPv4 组播与保留地址段，严格校验 HTTP(S) 来源和 `Host` 请求头，防护原型链查找，收紧 `npx`/`uvx` 与 base64 校验，并拒绝冲突的服务器名称或非法分页 `limit` 参数。 (#1892, #1893, #1895–#1897, #1906, #1907, #1915, #1916)
- 修复 MCP、OpenAPI 和向量截断中的运行边界问题：`prompts/get` 期间保持按需服务器存活，忽略定时器清理后的过期保活检查结果，避免 `process.env.PATH` 未设置时向 `stdio` 服务器传入字面量 `'undefined'`，避免将 UTF-16 OpenAPI 错误响应误判为二进制，在 `anyOf` 包含 `true` 时不再强转参数类型，并在 GPT token 截断时允许字面特殊 token 标记。 (#1901, #1902, #1905, #1919, #1921, #1928)
- 修复 [CLI 参数解析](https://docs.mcphub.app/zh/features/cli#全局参数)，在 `--` 分隔符后停止解析选项，并隔离凭据存储中的空凭据与原型链查找。优化窄屏下的控制台滚动与换行，细化 Git 插件市场错误提示，并将 `vite` 升级至 `6.4.6`。 (#1898, #1914, #1920, #1929, #1931)

#### New Contributors

- @bensynapse made their first contribution in #1900
- @751836594 made their first contribution in #1896
- @bdprk made their first contribution in #1901
- @iVampireSP made their first contribution in #1910
- @bitpont made their first contribution in #1923
- @Transcript-Fetch-Admin made their first contribution in #1924
- @carrabre made their first contribution in #1925

#### References

- fix: contain dashboard scrolling and wrap narrow layouts by @samanhappy in https://github.com/samanhappy/mcphub/pull/1931
- fix: prefer OAuth for Codex and Claude marketplace plugins by @samanhappy in https://github.com/samanhappy/mcphub/pull/1930
- fix(git-marketplace): expose baseUrlConfigured, clarify errors, reuse token, and default imported Skills enabled by @samanhappy in https://github.com/samanhappy/mcphub/pull/1929
- fix(keepalive): ignore stale health check results after interval cleanup by @bdprk in https://github.com/samanhappy/mcphub/pull/1928
- feat: add Mint to the local Market catalog by @carrabre in https://github.com/samanhappy/mcphub/pull/1925
- feat: add TranscriptFetch to servers.json by @Transcript-Fetch-Admin in https://github.com/samanhappy/mcphub/pull/1924
- feat: add Bitpont MCP to the Finance market catalog by @bitpont in https://github.com/samanhappy/mcphub/pull/1923
- fix(mcp): keep on-demand servers alive during prompts/get by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1921
- chore(deps-dev): bump vite from 6.4.5 to 6.4.6 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1920
- fix(embedding): allow literal special token markers during GPT token truncation by @bdprk in https://github.com/samanhappy/mcphub/pull/1919
- fix(oauth): reject raw braces in normalizeResourceUri by @bdprk in https://github.com/samanhappy/mcphub/pull/1918
- fix(cache): harden package name validation and npx/uvx spec parsing by @751836594 in https://github.com/samanhappy/mcphub/pull/1916
- fix(validation): reject single-dot server name and avoid dot-only slugs by @751836594 in https://github.com/samanhappy/mcphub/pull/1915
- fix(cli): isolate empty credentials and guard prototype lookups in profile store by @751836594 in https://github.com/samanhappy/mcphub/pull/1914
- fix(oauth): parse RFC 9728 resource_metadata in WWW-Authenticate headers by @751836594 in https://github.com/samanhappy/mcphub/pull/1913
- test(skill): verify MCPHub upgrades and application rollback by @samanhappy in https://github.com/samanhappy/mcphub/pull/1912
- fix(db): preserve legacy settings during rolling upgrades by @samanhappy in https://github.com/samanhappy/mcphub/pull/1911
- docs: add Leaflow one-click deploy button and sponsorship badge by @iVampireSP in https://github.com/samanhappy/mcphub/pull/1910
- feat(git-marketplace): allow adopting existing branch and split branchExists error by @samanhappy in https://github.com/samanhappy/mcphub/pull/1909
- fix(git-marketplace): remove redundant loading text and add HTTP proxy setting by @samanhappy in https://github.com/samanhappy/mcphub/pull/1908
- fix(registry): validate limit query parameter as a full positive integer by @bdprk in https://github.com/samanhappy/mcphub/pull/1907
- fix(groups): reject adding a server whose name conflicts with an existing alias by @bdprk in https://github.com/samanhappy/mcphub/pull/1906
- fix(params): avoid coercing values when an anyOf schema includes true by @bdprk in https://github.com/samanhappy/mcphub/pull/1905
- fix(openapi): avoid misclassifying UTF-16 error responses as binary by @bdprk in https://github.com/samanhappy/mcphub/pull/1902
- fix(stdio): avoid passing literal 'undefined' as PATH when process.env.PATH is unset by @bdprk in https://github.com/samanhappy/mcphub/pull/1901
- feat: add Fax for Agents to servers.json by @bensynapse in https://github.com/samanhappy/mcphub/pull/1900
- fix(db): normalize undefined and invalid retry options in withDbRetry by @751836594 in https://github.com/samanhappy/mcphub/pull/1899
- fix(cli): stop option parsing after -- separator in parseGlobalFlags and extractFlags by @751836594 in https://github.com/samanhappy/mcphub/pull/1898
- fix(auth): guard prototype header lookups and reject non-finite JSON body limits by @751836594 in https://github.com/samanhappy/mcphub/pull/1897
- fix(credentials): guard prototype lookups and isolate URL authority userinfo and backslashes by @751836594 in https://github.com/samanhappy/mcphub/pull/1896
- fix(openapi): validate multipart base64 strictly and escape backslashes in header tokens by @751836594 in https://github.com/samanhappy/mcphub/pull/1895
- fix(oauth): enforce HTTP(S) redirect URIs without fragments and preserve base subpaths by @751836594 in https://github.com/samanhappy/mcphub/pull/1894
- fix(cors): require strict HTTP(S) origins and validate Host header in resolveCorsOrigin by @751836594 in https://github.com/samanhappy/mcphub/pull/1893
- fix(ssrf): strip auth headers on cross-origin redirects and block IPv4 multicast/reserved ranges by @751836594 in https://github.com/samanhappy/mcphub/pull/1892
- docs: guide bilingual release graphics and verified documentation links by @samanhappy in https://github.com/samanhappy/mcphub/pull/1891
- feat(logs): attribute log entries to upstream tools by @11113127 in https://github.com/samanhappy/mcphub/pull/1876
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.4.0...v1.4.1

---

### 1.4.0 (2026-12-19)

#### Summary

MCPHub v1.4.0 lets teams distribute a group’s tools and Skills through a [private plugin marketplace](https://docs.mcphub.app/features/skills#private-claude-code-marketplace). Claude Code can connect directly over HTTP, and teams using Claude Code or Codex can export the marketplace as a ZIP or publish it to a private Git repository.

![MCPHub private plugin marketplace for Claude Code and Codex](https://github.com/samanhappy/mcphub/releases/download/v1.4.0/mcphub-v1.4.0-marketplace.png)

#### Features

- Open **Groups → Marketplace** to set the plugin name, [configure Git publishing](https://docs.mcphub.app/features/skills#git-marketplace-for-claude-code-and-codex), or copy the Claude Code installation command. The HTTP marketplace respects group access permissions. (#1882, #1883)
- In [Code Mode](https://docs.mcphub.app/features/code-mode#sandbox-api), inspect tools with `tools.describe()`, check separate search and call budgets with `tools.budget()`, and save partial results with `tools.checkpoint()`. Tool calls now support `throwOnError`, higher concurrency and call limits, and a 55-second run timeout. (#1863–#1865, #1867, #1868)
- Filter logs by upstream server in the dashboard, [via `?server=`](https://docs.mcphub.app/api-reference/logs#get-all-logs), or with the Admin MCP `get_logs` tool. (#1821, #1870)
- Route form prompts to the client that initiated each tool call on [shared and personal connections](https://docs.mcphub.app/api-reference/mcp-http#shared-and-personal-connections). (#1854)
- Group cards have simpler actions, and dropdowns now share a consistent design. The catalog adds AlphaOSINT and GetYouTubeTranscript and removes the legacy MCPRouter cloud integration. (#1887, #1880, #1859, #1884, #1860)

#### Fixes

- OpenAPI preserves binary responses and serializes [form query arrays](https://docs.mcphub.app/configuration/mcp-settings#type-openapi) correctly with `explode=false`. (#1878, #1845)
- [Smart Routing](https://docs.mcphub.app/features/smart-routing#progressive-disclosure-mode) omits on-demand servers whose last start failed from tool descriptions. Searches and calls can still retry them. MCPHub briefly reuses upstream lists when `ttlMs` is omitted. (#1866, #1851)
- Server and group changes honor the [CLI’s `--json` flag](https://docs.mcphub.app/features/cli#groups). Branding uploads are validated and [changes are logged](https://docs.mcphub.app/features/monitoring#configuration-audit-trail-postgresql-mode). Dashboard forms reduce unwanted Chrome autofill and clarify Skill publishing. (#1861, #1874, #1875)

#### 摘要

MCPHub v1.4.0 支持通过[私有插件市场](https://docs.mcphub.app/zh/features/skills#claude-code-私有插件市场)分发分组中的工具和 Skills。Claude Code 可通过 HTTP 直接接入。使用 Claude Code 或 Codex 的团队也可以将市场导出为 ZIP，或发布到私有 Git 仓库。

![MCPHub 私有插件市场，支持 Claude Code 和 Codex](https://github.com/samanhappy/mcphub/releases/download/v1.4.0/mcphub-v1.4.0-marketplace-zh.png)

#### 功能

- 在分组卡片中打开插件市场，即可设置插件名、[配置 Git 发布](https://docs.mcphub.app/zh/features/skills#claude-code-和-codex-的-git-插件市场)或复制 Claude Code 安装命令。HTTP 市场按分组权限控制访问。 (#1882, #1883)
- [Code Mode](https://docs.mcphub.app/zh/features/code-mode#沙箱-api) 可用 `tools.describe()` 查看工具详情，用 `tools.budget()` 分别查询搜索和调用的剩余额度，用 `tools.checkpoint()` 保存阶段性结果。工具调用新增 `throwOnError` 选项，提高了并发和调用次数上限，单次运行超时时间延长至 55 秒。 (#1863–#1865, #1867, #1868)
- 可在控制台、API 的 [`?server=` 参数](https://docs.mcphub.app/zh/api-reference/logs#获取所有日志)或 Admin MCP 的 `get_logs` 工具中按上游服务器筛选日志。 (#1821, #1870)
- [共享连接和个人连接](https://docs.mcphub.app/zh/api-reference/mcp-http#共享连接和个人连接)上的表单请求都会转发给发起本次工具调用的客户端。 (#1854)
- 简化分组卡片操作，统一下拉选择器。市场新增 AlphaOSINT 和 GetYouTubeTranscript，移除旧版 MCPRouter 云市场集成。 (#1887, #1880, #1859, #1884, #1860)

#### 修复

- OpenAPI 完整保留二进制响应，并在 `explode=false` 时正确序列化 [form 风格的查询数组](https://docs.mcphub.app/zh/configuration/mcp-settings#type-openapi)。 (#1878, #1845)
- [智能路由](https://docs.mcphub.app/zh/features/smart-routing#渐进式披露模式)在工具说明的服务器列表中隐藏上次按需启动失败的服务器，搜索和调用仍可重试。未指定 `ttlMs` 时，MCPHub 会短暂复用上游列表。 (#1866, #1851)
- [CLI 修改服务器和分组](https://docs.mcphub.app/zh/features/cli#groups)时遵循 `--json` 参数。品牌资源上传增加校验和[变更记录](https://docs.mcphub.app/zh/features/monitoring#配置审计日志（postgresql-模式）)。控制台减少 Chrome 误填，并改进 Skill 发布提示。 (#1861, #1874, #1875)

#### New Contributors

- @johnisanerd made their first contribution in #1859
- @rahulkodes made their first contribution in #1851
- @tanbopiao made their first contribution in #1813
- @webdevsamran made their first contribution in #1870
- @pushkarsingh32 made their first contribution in #1884

#### References

- test: add verify-mcphub-image skill for Docker smoke tests by @samanhappy in https://github.com/samanhappy/mcphub/pull/1890
- refactor: simplify group cards and unify dashboard actions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1887
- docs: clarify dashboard usability and PR screenshot requirements by @samanhappy in https://github.com/samanhappy/mcphub/pull/1886
- docs: add visual media guidance to polish-release skill by @samanhappy in https://github.com/samanhappy/mcphub/pull/1885
- feat: add GetYouTubeTranscript to servers.json by @pushkarsingh32 in https://github.com/samanhappy/mcphub/pull/1884
- feat(plugins): export and publish Git marketplaces for Claude Code and Codex by @samanhappy in https://github.com/samanhappy/mcphub/pull/1883
- feat(skills): serve a private Claude Code marketplace for authorized groups by @samanhappy in https://github.com/samanhappy/mcphub/pull/1882
- feat(ui): add shared Select component and replace native selects by @samanhappy in https://github.com/samanhappy/mcphub/pull/1880
- docs(agents): document gh --attach for UI review screenshots by @samanhappy in https://github.com/samanhappy/mcphub/pull/1879
- fix(openapi): preserve binary HTTP responses as lossless MCP content by @samanhappy in https://github.com/samanhappy/mcphub/pull/1878
- fix: prevent Chrome autofill on settings/forms and improve skill publication UX by @samanhappy in https://github.com/samanhappy/mcphub/pull/1875
- fix(branding): validate uploads and record changes by @jpcshka in https://github.com/samanhappy/mcphub/pull/1874
- feat(admin-mcp): add optional server filter to get_logs tool by @webdevsamran in https://github.com/samanhappy/mcphub/pull/1870
- feat(code-mode): raise tool-call and concurrency budgets, 55s run timeout by @raman325 in https://github.com/samanhappy/mcphub/pull/1868
- feat(code-mode): add tools.describe to the sandbox by @raman325 in https://github.com/samanhappy/mcphub/pull/1867
- fix(smart-routing): omit failed on-demand servers from the meta-tool roster by @raman325 in https://github.com/samanhappy/mcphub/pull/1866
- feat(code-mode): add throwOnError option to tools.call by @raman325 in https://github.com/samanhappy/mcphub/pull/1865
- feat(code-mode): split search and call budgets and expose tools.budget() by @raman325 in https://github.com/samanhappy/mcphub/pull/1864
- feat(code-mode): preserve partial results with tools.checkpoint by @raman325 in https://github.com/samanhappy/mcphub/pull/1863
- fix(cli): honor --json for server and group mutations by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1861
- chore(market): remove legacy MCPRouter cloud market integration by @samanhappy in https://github.com/samanhappy/mcphub/pull/1860
- feat: add AlphaOSINT MCP Servers to servers.json by @johnisanerd in https://github.com/samanhappy/mcphub/pull/1859
- feat(elicitation): forward form elicitation per tool call on shared and personal connections by @11113127 in https://github.com/samanhappy/mcphub/pull/1854
- fix: reuse modern upstream lists briefly when ttlMs is omitted by @rahulkodes in https://github.com/samanhappy/mcphub/pull/1851
- fix(openapi): honor explode=false for form query arrays by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1845
- feat(logs): attribute log entries to upstream servers and filter by ?server= by @11113127 in https://github.com/samanhappy/mcphub/pull/1821
- docs: add tag naming conventions for producers (#1718) by @tanbopiao in https://github.com/samanhappy/mcphub/pull/1813
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.15...v1.4.0

---

### 1.3.15 (2026-12-17)

#### Summary

MCPHub v1.3.15 introduces Skill revision history with change auditing and a dashboard history view, supports custom logo and favicon branding, and reconciles `systemConfig.toolPolicies` during settings sync. It adds Vietnamese documentation and README, welcomes TestMu Embody to the local Market catalog, and streamlines the dashboard by moving server file staging into Edit Server with compact tool tags. Reliability and security improve with log SSE streams closing on privilege or session revocation, preserved HTTP installation settings in Market, intact OAuth redirect URI query values, disambiguated multi-server group events, and completed Arabic and Ukrainian tool tag translations.

#### Features

- Keep revision history and audit Skill changes by @rexding97 in https://github.com/samanhappy/mcphub/pull/1832
- Add revision history to the Skill dashboard by @rexding97 in https://github.com/samanhappy/mcphub/pull/1833
- Support custom logo and favicon by @samanhappy in https://github.com/samanhappy/mcphub/pull/1840
- Reconcile systemConfig.toolPolicies in settings sync by @ThomasB-1984 in https://github.com/samanhappy/mcphub/pull/1839
- Add Vietnamese documentation by @thangnm93 in https://github.com/samanhappy/mcphub/pull/1849
- Add Vietnamese README by @thangnm93 in https://github.com/samanhappy/mcphub/pull/1846
- Add TestMu Embody to the local Market catalog by @SparshKesari in https://github.com/samanhappy/mcphub/pull/1843
- Move server file staging to Edit Server and compact tool tags by @samanhappy in https://github.com/samanhappy/mcphub/pull/1856

#### Fixes

- Close active log SSE streams on privilege or session revocation by @samanhappy in https://github.com/samanhappy/mcphub/pull/1855
- Preserve HTTP installation settings and validate catalog defaults in Market by @samanhappy in https://github.com/samanhappy/mcphub/pull/1847
- Keep redirect URI query values as written when dropping server in OAuth by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1772
- Disambiguate multi-server group events by server name or alias by @samanhappy in https://github.com/samanhappy/mcphub/pull/1836
- Add missing tool tag translations to ar and uk locales by @samanhappy in https://github.com/samanhappy/mcphub/pull/1841
- Shorten the Skill revision banner action labels by @rexding97 in https://github.com/samanhappy/mcphub/pull/1858

#### 摘要

MCPHub v1.3.15 引入 Skill 修订历史，支持变更审计与仪表盘历史视图，支持自定义 Logo 和 Favicon 品牌标识，并在设置同步时对齐 `systemConfig.toolPolicies`。本版本新增越南语文档和 README，本地 Market 目录迎来 TestMu Embody，仪表盘将服务器文件暂存移至编辑服务器弹窗并精简工具标签。可靠性与安全性方面，权限或会话撤销时会关闭活跃的日志 SSE 流，Market 保留 HTTP 安装设置，OAuth 重定向 URI 查询参数保持原样，多服务器分组事件按名称或别名区分，并补齐阿拉伯语和乌克兰语的工具标签翻译。

#### 功能

- 保留 Skill 修订历史并审计变更 by @rexding97 in https://github.com/samanhappy/mcphub/pull/1832
- Skill 仪表盘新增修订历史视图 by @rexding97 in https://github.com/samanhappy/mcphub/pull/1833
- 支持自定义 Logo 和 Favicon by @samanhappy in https://github.com/samanhappy/mcphub/pull/1840
- 设置同步时对齐 systemConfig.toolPolicies by @ThomasB-1984 in https://github.com/samanhappy/mcphub/pull/1839
- 新增越南语文档 by @thangnm93 in https://github.com/samanhappy/mcphub/pull/1849
- 新增越南语 README by @thangnm93 in https://github.com/samanhappy/mcphub/pull/1846
- 本地 Market 目录新增 TestMu Embody by @SparshKesari in https://github.com/samanhappy/mcphub/pull/1843
- 服务器文件暂存移至编辑服务器弹窗并精简工具标签 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1856

#### 修复

- 权限或会话撤销时关闭活跃的日志 SSE 流 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1855
- Market 保留 HTTP 安装设置并校验目录默认值 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1847
- OAuth 移除服务器时保持重定向 URI 查询参数原样 by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1772
- 多服务器分组事件按服务器名称或别名区分 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1836
- 补充阿拉伯语和乌克兰语缺失的工具标签翻译 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1841
- 缩短 Skill 修订横幅的操作按钮文案 by @rexding97 in https://github.com/samanhappy/mcphub/pull/1858

#### New Contributors

- @SparshKesari made their first contribution in #1843
- @rexding97 made their first contribution in #1832

#### References

- fix(skills): shorten the revision banner action labels by @rexding97 in https://github.com/samanhappy/mcphub/pull/1858
- docs(agents): restrict PR triage labels to Next action workflow by @samanhappy in https://github.com/samanhappy/mcphub/pull/1857
- refactor(dashboard): move server file staging to Edit Server and compact tool tags by @samanhappy in https://github.com/samanhappy/mcphub/pull/1856
- fix: close active log SSE streams on privilege or session revocation by @samanhappy in https://github.com/samanhappy/mcphub/pull/1855
- fix(docs): vertically center MCPHub logo SVG by @samanhappy in https://github.com/samanhappy/mcphub/pull/1853
- refactor(docs): switch Mintlify navigation to native languages by @samanhappy in https://github.com/samanhappy/mcphub/pull/1850
- docs: add Vietnamese documentation by @thangnm93 in https://github.com/samanhappy/mcphub/pull/1849
- fix(market): preserve HTTP installation settings and validate catalog defaults by @samanhappy in https://github.com/samanhappy/mcphub/pull/1847
- docs: add Vietnamese README by @thangnm93 in https://github.com/samanhappy/mcphub/pull/1846
- feat: add TestMu Embody to the local Market catalog by @SparshKesari in https://github.com/samanhappy/mcphub/pull/1843
- fix(i18n): add missing tool tag translations to ar and uk locales by @samanhappy in https://github.com/samanhappy/mcphub/pull/1841
- feat(branding): support custom logo and favicon by @samanhappy in https://github.com/samanhappy/mcphub/pull/1840
- feat: reconcile systemConfig.toolPolicies in settings sync (#1838) by @ThomasB-1984 in https://github.com/samanhappy/mcphub/pull/1839
- fix(events): disambiguate multi-server group events by server name or alias by @samanhappy in https://github.com/samanhappy/mcphub/pull/1836
- feat(skills): add revision history to the Skill dashboard by @rexding97 in https://github.com/samanhappy/mcphub/pull/1833
- feat(skills): keep revision history and audit Skill changes by @rexding97 in https://github.com/samanhappy/mcphub/pull/1832
- fix(oauth): keep redirect URI query values as written when dropping server by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1772
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.14...v1.3.15

---

### 1.3.14 (2026-12-16)

#### Summary

MCPHub v1.3.14 expands internationalization with Arabic and Ukrainian locales, brings tool-level tags and partial re-embedding to Smart Routing, adds combined per-server event delivery settings with wildcard callback origins, proxies upstream Skills by default on direct server routes, and lets deployments relocate data via `MCPHUB_DATA_DIR`. It also adds four new servers to the local Market catalog and improves reliability for always-on stdio servers, on-demand restarts, OAuth reconnects, dashboard logout, and OpenAPI schema export.

#### Features

- Add `MCPHUB_DATA_DIR` to relocate Skills, MCPB uploads and staging defaults by @goul4rt in https://github.com/samanhappy/mcphub/pull/1803
- Add Arabic (ar) locale with right-to-left layout by @moamen-ui in https://github.com/samanhappy/mcphub/pull/1802
- Add Ukrainian translations by @vitaliytv in https://github.com/samanhappy/mcphub/pull/1827
- Allow single-level wildcard callback origins for events by @samanhappy in https://github.com/samanhappy/mcphub/pull/1810
- Combine and filter per-server event delivery settings by @samanhappy in https://github.com/samanhappy/mcphub/pull/1811
- Proxy upstream Skills by default on direct server routes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1787
- Add tool-level tags, API, partial re-embedding, and dashboard UI to Smart Routing by @wuning159 in https://github.com/samanhappy/mcphub/pull/1753
- Add Revenue Scout to the local Market catalog by @akii-technologies in https://github.com/samanhappy/mcphub/pull/1815
- Add Eventtia to the local Market catalog by @eventtia-tech in https://github.com/samanhappy/mcphub/pull/1817
- Add A7s Analytics (A7s.ai) to the local Market catalog by @liuxiaopai-ai in https://github.com/samanhappy/mcphub/pull/1826
- Add Improvado MCP to the local Market catalog by @kommaks-i in https://github.com/samanhappy/mcphub/pull/1825

#### Fixes

- Add missing app.logoutFailed translation for Ukrainian by @samanhappy in https://github.com/samanhappy/mcphub/pull/1837
- Confirm dashboard logout on the configured Better Auth path by @samanhappy in https://github.com/samanhappy/mcphub/pull/1822
- Resolve escaped definition names in exported OpenAPI schemas by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1814
- Start a new on-demand child after the old one exits on its own by @pacocartones in https://github.com/samanhappy/mcphub/pull/1806
- Recover always-on stdio servers after exit by @yybht155 in https://github.com/samanhappy/mcphub/pull/1764
- Start shared OAuth authorization when a slow reconnect settles by @11113127 in https://github.com/samanhappy/mcphub/pull/1681
- Add dashboard texts missing in French, Turkish and Brazilian Portuguese by @pacocartones in https://github.com/samanhappy/mcphub/pull/1805

#### 摘要

MCPHub v1.3.14 新增阿拉伯语和乌克兰语支持，为智能路由带来工具级标签与部分重新嵌入，事件支持按服务器合并筛选投递设置与单级通配符回调来源，直接服务器路由默认代理上游 Skills，并支持通过 `MCPHUB_DATA_DIR` 迁移数据目录。本版本还向本地 Market 目录新增四个服务，并提升了常驻 stdio 服务器恢复、按需重启、OAuth 重连、仪表盘登出和 OpenAPI 模式导出的可靠性。

#### 功能

- 新增 `MCPHUB_DATA_DIR`，用于迁移 Skills、MCPB 上传和暂存目录的默认位置 by @goul4rt in https://github.com/samanhappy/mcphub/pull/1803
- 新增阿拉伯语（ar）语言包并支持从右到左布局 by @moamen-ui in https://github.com/samanhappy/mcphub/pull/1802
- 新增乌克兰语翻译 by @vitaliytv in https://github.com/samanhappy/mcphub/pull/1827
- 事件回调来源支持单级通配符 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1810
- 支持按服务器合并与筛选事件投递设置 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1811
- 直接服务器路由默认代理上游 Skills by @samanhappy in https://github.com/samanhappy/mcphub/pull/1787
- 智能路由新增工具级标签、API、部分重新嵌入及仪表盘界面 by @wuning159 in https://github.com/samanhappy/mcphub/pull/1753
- 本地 Market 目录新增 Revenue Scout by @akii-technologies in https://github.com/samanhappy/mcphub/pull/1815
- 本地 Market 目录新增 Eventtia by @eventtia-tech in https://github.com/samanhappy/mcphub/pull/1817
- 本地 Market 目录新增 A7s Analytics（A7s.ai） by @liuxiaopai-ai in https://github.com/samanhappy/mcphub/pull/1826
- 本地 Market 目录新增 Improvado MCP by @kommaks-i in https://github.com/samanhappy/mcphub/pull/1825

#### 修复

- 补充乌克兰语中缺失的 app.logoutFailed 翻译 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1837
- 在配置的 Better Auth 路径上确认仪表盘登出 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1822
- 修复导出的 OpenAPI 模式中转义定义名解析问题 by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1814
- 按需服务器旧进程自行退出后启动新子进程 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1806
- 常驻 stdio 服务器退出后自动恢复 by @yybht155 in https://github.com/samanhappy/mcphub/pull/1764
- 慢速重连完成后启动共享 OAuth 授权 by @11113127 in https://github.com/samanhappy/mcphub/pull/1681
- 补充法语、土耳其语和巴西葡萄牙语缺失的仪表盘文案 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1805

#### New Contributors

- @akii-technologies made their first contribution in #1815
- @moamen-ui made their first contribution in #1802
- @eventtia-tech made their first contribution in #1817
- @liuxiaopai-ai made their first contribution in #1826
- @kommaks-i made their first contribution in #1825
- @yybht155 made their first contribution in #1764

#### References

- fix(i18n): add missing app.logoutFailed translation for Ukrainian by @samanhappy in https://github.com/samanhappy/mcphub/pull/1837
- docs: highlight MCPHub Enterprise Early Access in README by @samanhappy in https://github.com/samanhappy/mcphub/pull/1830
- docs: require English and Chinese public docs to stay in sync by @samanhappy in https://github.com/samanhappy/mcphub/pull/1828
- feat(i18n): add Ukrainian translations by @vitaliytv in https://github.com/samanhappy/mcphub/pull/1827
- feat: add A7s Analytics (A7s.ai) to the local Market catalog by @liuxiaopai-ai in https://github.com/samanhappy/mcphub/pull/1826
- feat: add Improvado MCP to the local Market catalog by @kommaks-i in https://github.com/samanhappy/mcphub/pull/1825
- fix: confirm dashboard logout on the configured Better Auth path by @samanhappy in https://github.com/samanhappy/mcphub/pull/1822
- feat: Add Eventtia to the local Market catalog by @eventtia-tech in https://github.com/samanhappy/mcphub/pull/1817
- feat: Add Revenue Scout to the local Market catalog by @akii-technologies in https://github.com/samanhappy/mcphub/pull/1815
- fix(openapi): resolve escaped definition names in exported schemas by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1814
- feat(events): combine and filter per-server delivery settings by @samanhappy in https://github.com/samanhappy/mcphub/pull/1811
- feat(events): allow single-level wildcard callback origins by @samanhappy in https://github.com/samanhappy/mcphub/pull/1810
- fix(on-demand): start a new child after the old one exits on its own by @pacocartones in https://github.com/samanhappy/mcphub/pull/1806
- fix(i18n): add the dashboard texts missing in French, Turkish and Brazilian Portuguese by @pacocartones in https://github.com/samanhappy/mcphub/pull/1805
- docs: show the log and health responses the server sends by @pacocartones in https://github.com/samanhappy/mcphub/pull/1804
- feat: add MCPHUB_DATA_DIR to relocate Skills, MCPB uploads and staging defaults by @goul4rt in https://github.com/samanhappy/mcphub/pull/1803
- feat(i18n): add Arabic (ar) locale with right-to-left layout by @moamen-ui in https://github.com/samanhappy/mcphub/pull/1802
- feat(skills): proxy upstream Skills by default on direct server routes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1787
- fix: recover always-on stdio servers after exit by @yybht155 in https://github.com/samanhappy/mcphub/pull/1764
- feat(smart-routing): add tool-level tags, API, partial re-embedding, and dashboard UI by @wuning159 in https://github.com/samanhappy/mcphub/pull/1753
- fix(oauth): start shared authorization when a slow reconnect settles by @11113127 in https://github.com/samanhappy/mcphub/pull/1681
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.13...v1.3.14

---

### 1.3.13 (2026-12-13)

#### Summary

MCP Events now stream group events and bridge push subscriptions to webhooks, and the market catalog gains the Taskade MCP server. Tool-result compression can be excluded per server and never truncates encoded binary payloads. Security and reliability improve across the board: the settings API no longer exposes password hashes or OAuth secrets, idle Streamable HTTP sessions expire, shared OAuth links survive the callback, and a series of fixes keep parameters, embeddings and truncated text intact. The README is now also available in Russian.

#### Features

- Stream group events and bridge push subscriptions to webhooks. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1783
- Exclude specific servers from tool-result compression; encoded binary payloads are never truncated. by @jnbp in https://github.com/samanhappy/mcphub/pull/1630
- Add the Taskade MCP server to the market catalog. by @johnxie in https://github.com/samanhappy/mcphub/pull/1780
- Read the README in Russian. by @jpcshka in https://github.com/samanhappy/mcphub/pull/1786
- Learn about MCPHub Enterprise and its roadmap from all five READMEs. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1793
- Find a Simafri self-hosting guide next to the deploy buttons. by @simon-vasconcelos-lee in https://github.com/samanhappy/mcphub/pull/1796

#### Fixes

- Stop returning password hashes, OAuth secrets and user configs from the settings API. by @ege-arhan in https://github.com/samanhappy/mcphub/pull/1785
- Expire idle stateful Streamable HTTP sessions. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1781
- Release upstream HTTP abort listeners after responses complete. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1784
- Reuse compiled JSON schemas across JavaScript realms. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1782
- Hand out shared OAuth links that the callback still accepts. by @raman325 in https://github.com/samanhappy/mcphub/pull/1714
- Update existing skills in place while preserving their publication. by @bimboooo55 in https://github.com/samanhappy/mcphub/pull/1750
- Keep numeric strings that a double would change when passing parameters. by @pacocartones in https://github.com/samanhappy/mcphub/pull/1795
- Read the Better Auth pool's database timeouts like the main pool. by @pacocartones in https://github.com/samanhappy/mcphub/pull/1800
- Leave room for bge-m3's special tokens when truncating embeddings input. by @pacocartones in https://github.com/samanhappy/mcphub/pull/1798
- Don't split a surrogate pair when truncating embedding text. by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1792
- Don't split a surrogate pair when compressing tool results. by @pacocartones in https://github.com/samanhappy/mcphub/pull/1797
- Don't fire timeouts immediately for NaN or very long durations. by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1794
- Skip the tool cache update when a failed call finds the same tools. by @pacocartones in https://github.com/samanhappy/mcphub/pull/1791
- Answer 400 for repeated query parameters on cloud and registry routes. by @pacocartones in https://github.com/samanhappy/mcphub/pull/1790
- Reject empty --params-json before calling a tool from the CLI. by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1789
- Align the pnpm version across README translations. by @jpcshka in https://github.com/samanhappy/mcphub/pull/1788

#### 摘要

MCP 事件现在支持分组事件流，并可将推送订阅桥接到 Webhook；市场目录新增 Taskade MCP 服务器。工具结果压缩支持按服务器排除，且不再截断编码后的二进制负载。安全性与稳定性全面提升：设置 API 不再返回密码哈希和 OAuth 密钥，空闲的 Streamable HTTP 会话会自动过期，共享 OAuth 链接在回调时仍然有效，另有一系列修复确保参数、嵌入文本和截断内容不被破坏。README 新增俄语版本。

#### 功能

- 支持分组事件流，并可将推送订阅桥接到 Webhook。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1783
- 工具结果压缩支持按服务器排除，且不再截断编码后的二进制负载。 by @jnbp in https://github.com/samanhappy/mcphub/pull/1630
- 市场目录新增 Taskade MCP 服务器。 by @johnxie in https://github.com/samanhappy/mcphub/pull/1780
- README 新增俄语版本。 by @jpcshka in https://github.com/samanhappy/mcphub/pull/1786
- 五个语言的 README 均介绍 MCPHub Enterprise 并链接其路线图。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1793
- 部署按钮旁新增 Simafri 自托管指南链接。 by @simon-vasconcelos-lee in https://github.com/samanhappy/mcphub/pull/1796

#### 修复

- 设置 API 不再返回密码哈希、OAuth 密钥和用户配置。 by @ege-arhan in https://github.com/samanhappy/mcphub/pull/1785
- 空闲的有状态 Streamable HTTP 会话会自动过期。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1781
- 上游 HTTP 响应完成后释放 abort 监听器，避免泄漏。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1784
- 跨 JavaScript realm 复用已编译的 JSON Schema。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1782
- 共享 OAuth 链接在回调校验时仍然有效。 by @raman325 in https://github.com/samanhappy/mcphub/pull/1714
- 支持原地更新已有技能，并保留其发布状态。 by @bimboooo55 in https://github.com/samanhappy/mcphub/pull/1750
- 传参时保留 double 表示会改变的数字字符串。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1795
- Better Auth 连接池与主连接池读取相同的数据库超时配置。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1800
- 截断嵌入输入时为 bge-m3 的特殊 token 预留空间。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1798
- 截断嵌入文本时不再拆开代理对。 by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1792
- 压缩工具结果时不再拆开代理对。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1797
- NaN 或超长超时时长不再导致超时立即触发。 by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1794
- 调用失败但工具列表未变化时跳过工具缓存更新。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1791
- cloud 与 registry 路由对重复查询参数返回 400。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1790
- CLI 在调用工具前拒绝空的 --params-json。 by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1789
- 各语言 README 的 pnpm 版本保持一致。 by @jpcshka in https://github.com/samanhappy/mcphub/pull/1788

#### New Contributors

- @jnbp made their first contribution in #1630
- @ege-arhan made their first contribution in #1785
- @johnxie made their first contribution in #1780
- @simon-vasconcelos-lee made their first contribution in #1796

#### References

- fix(auth): read the Better Auth pool's DB timeouts like the main pool by @pacocartones in https://github.com/samanhappy/mcphub/pull/1800
- fix(embeddings): leave room for bge-m3's special tokens when truncating by @pacocartones in https://github.com/samanhappy/mcphub/pull/1798
- fix(compression): don't split a surrogate pair when cutting tool results by @pacocartones in https://github.com/samanhappy/mcphub/pull/1797
- docs: link a Simafri self-hosting guide next to the deploy buttons by @simon-vasconcelos-lee in https://github.com/samanhappy/mcphub/pull/1796
- fix(params): keep numeric strings a double would change by @pacocartones in https://github.com/samanhappy/mcphub/pull/1795
- fix(withTimeout): don't fire at once for NaN or very long timeouts by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1794
- docs: introduce MCPHub Enterprise and link its roadmap across all five READMEs by @samanhappy in https://github.com/samanhappy/mcphub/pull/1793
- fix(embeddings): don't split a surrogate pair when truncating text by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1792
- fix(mcp): skip the tool cache update when a failed call finds the same tools by @pacocartones in https://github.com/samanhappy/mcphub/pull/1791
- fix(cloud,registry): answer 400 for repeated query parameters by @pacocartones in https://github.com/samanhappy/mcphub/pull/1790
- fix(cli): reject empty --params-json before calling a tool by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1789
- docs(readme): align pnpm version across translations by @jpcshka in https://github.com/samanhappy/mcphub/pull/1788
- docs(readme): add Russian translation by @jpcshka in https://github.com/samanhappy/mcphub/pull/1786
- fix(settings): stop returning password hashes, OAuth secrets and user configs by @ege-arhan in https://github.com/samanhappy/mcphub/pull/1785
- fix(mcp): release upstream HTTP abort listeners after response completion by @samanhappy in https://github.com/samanhappy/mcphub/pull/1784
- feat(events): stream group events and bridge push subscriptions to webhooks by @samanhappy in https://github.com/samanhappy/mcphub/pull/1783
- fix(validator): reuse compiled JSON schemas across JavaScript realms by @samanhappy in https://github.com/samanhappy/mcphub/pull/1782
- fix(mcp): expire idle stateful Streamable HTTP sessions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1781
- feat: add Taskade MCP server to the market catalog by @johnxie in https://github.com/samanhappy/mcphub/pull/1780
- fix(skills): allow updating existing skills in place while preserving publication by @bimboooo55 in https://github.com/samanhappy/mcphub/pull/1750
- fix(oauth): hand out a shared OAuth link the callback will still accept by @raman325 in https://github.com/samanhappy/mcphub/pull/1714
- fix(compression): never truncate encoded binary payloads; add per-server exclusion by @jnbp in https://github.com/samanhappy/mcphub/pull/1630
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.12...v1.3.13

---

### 1.3.12 (2026-12-13)

#### Summary

Administrators can now manage user groups in the dashboard and automate administrative tasks through MCP. This release also adds enterprise-managed authorization, trusted webhook delivery for MCP Events, and dashboard support for Russian and Brazilian Portuguese.

#### Features

- Manage user groups and their members in the dashboard. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1777
- Use the new admin MCP endpoint for administrative tasks. by @albertorizzi in https://github.com/samanhappy/mcphub/pull/1758
- Deliver MCP Events to trusted webhooks. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1751
- Use the JWT bearer grant for enterprise-managed authorization (ID-JAG). by @frd1201 in https://github.com/samanhappy/mcphub/pull/1773
- Plug custom OIDC sign-in reconciliation logic into Better Auth callbacks. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1778
- Set an optional prefix for credential values in HTTP headers. by @ThomasB-1984 in https://github.com/samanhappy/mcphub/pull/1767
- Use the dashboard in Russian. by @jpcshka in https://github.com/samanhappy/mcphub/pull/1768
- The dashboard now discovers available locales automatically and supports Brazilian Portuguese. by @bsmoreno2910 in https://github.com/samanhappy/mcphub/pull/1624

#### Fixes

- Refresh the dashboard when an OAuth callback completes. by @raman325 in https://github.com/samanhappy/mcphub/pull/1755
- Parse JSON array strings passed to array parameters. by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1775
- Keep `*` working as a wildcard even when the name contains a literal asterisk. by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1774
- Ignore case and default ports when comparing the Host header for CORS checks. by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1771
- Ignore repeated query parameters on legacy OpenAPI specification routes. by @pacocartones in https://github.com/samanhappy/mcphub/pull/1770
- Restore missing Russian labels for credential prefixes. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1776
- Exclude self-contained frontend extensions from the Russian locale test scan. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1779

#### 摘要

管理员现在可以在控制台管理用户组，也可以通过 MCP 自动执行管理任务。本次更新还支持企业托管授权和通过受信任的 Webhook 投递 MCP 事件，并为控制台新增俄语和巴西葡萄牙语支持。

#### 功能

- 在控制台管理用户组及其成员。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1777
- 通过新增的管理端 MCP 端点执行管理操作。 by @albertorizzi in https://github.com/samanhappy/mcphub/pull/1758
- 将 MCP 事件投递到受信任的 Webhook。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1751
- 支持通过 JWT Bearer 授权方式实现企业托管授权（ID-JAG）。 by @frd1201 in https://github.com/samanhappy/mcphub/pull/1773
- 支持在 Better Auth 回调中接入自定义 OIDC 登录同步逻辑。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1778
- 可为 HTTP 请求头中的凭据值设置前缀。 by @ThomasB-1984 in https://github.com/samanhappy/mcphub/pull/1767
- 控制台新增俄语支持。 by @jpcshka in https://github.com/samanhappy/mcphub/pull/1768
- 控制台自动发现可用语言，并新增巴西葡萄牙语支持。 by @bsmoreno2910 in https://github.com/samanhappy/mcphub/pull/1624

#### 修复

- OAuth 回调完成后自动刷新控制台。 by @raman325 in https://github.com/samanhappy/mcphub/pull/1755
- 正确解析以 JSON 字符串形式传入的数组参数。 by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1775
- 即使名称本身含有星号，匹配模式中的 `*` 仍按通配符处理。 by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1774
- CORS 检查比对 Host 请求头时忽略大小写和默认端口。 by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1771
- 旧版 OpenAPI 规范路由会忽略重复的查询参数。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1770
- 补齐凭据前缀相关的俄语翻译。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1776
- 俄语翻译测试跳过独立的前端扩展模块。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1779

#### New Contributors

- @jpcshka made their first contribution in #1768
- @sarankumar1325 made their first contribution in #1774
- @ThomasB-1984 made their first contribution in #1767
- @bsmoreno2910 made their first contribution in #1624
- @frd1201 made their first contribution in #1773

#### References

- fix(test): skip self-contained frontend extension modules in russianLocale scan by @samanhappy in https://github.com/samanhappy/mcphub/pull/1779
- feat(auth): add generic OIDC sign-in reconciler SPI for Better Auth callbacks by @samanhappy in https://github.com/samanhappy/mcphub/pull/1778
- feat(users): add first-class flat user groups and management UI by @samanhappy in https://github.com/samanhappy/mcphub/pull/1777
- fix(i18n): add missing Russian credential prefix translations by @samanhappy in https://github.com/samanhappy/mcphub/pull/1776
- fix(params): parse JSON array strings for array parameters by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1775
- fix(name-pattern): treat a pattern * as a wildcard even when the name has a literal * by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1774
- feat(oauth): JWT bearer grant for enterprise-managed authorization (ID-JAG) by @frd1201 in https://github.com/samanhappy/mcphub/pull/1773
- fix(cors): compare the Host header case-insensitively and without the default port by @sarankumar1325 in https://github.com/samanhappy/mcphub/pull/1771
- fix(openapi): ignore repeated query parameters on the legacy spec routes by @pacocartones in https://github.com/samanhappy/mcphub/pull/1770
- feat(i18n): add Russian localization by @jpcshka in https://github.com/samanhappy/mcphub/pull/1768
- feat(credentials): add an optional value prefix to header credential slots by @ThomasB-1984 in https://github.com/samanhappy/mcphub/pull/1767
- feat: add the admin MCP endpoint (ADR 0007) by @albertorizzi in https://github.com/samanhappy/mcphub/pull/1758
- fix(oauth): refresh the dashboard when an OAuth callback finishes by @raman325 in https://github.com/samanhappy/mcphub/pull/1755
- feat: support trusted MCP Events webhook delivery by @samanhappy in https://github.com/samanhappy/mcphub/pull/1751
- feat(i18n): discover dashboard locales and add Brazilian Portuguese by @bsmoreno2910 in https://github.com/samanhappy/mcphub/pull/1624
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.11...v1.3.12

---

### 1.3.11 (2026-12-12)

#### Summary

MCPHub v1.3.11 adds encryption at rest for server environment variables and HTTP header values, and makes it easier to narrow `$smart` searches by tag or server. It also improves CLI input validation, preserves more configuration during imports and edits, and fixes long-running connection timers.

#### Features

- Encrypt stored server environment variables and HTTP header values with AES-256-GCM by @samanhappy in https://github.com/samanhappy/mcphub/pull/1732
- Filter `$smart` search results by tag and server by @wuning159 in https://github.com/samanhappy/mcphub/pull/1720
- Add Schedurly to the MCP marketplace catalog by @louiejancevski in https://github.com/samanhappy/mcphub/pull/1746
- Document Enterprise Identity Federation in English and Chinese, including Keycloak and Casdoor setup tutorials. https://github.com/samanhappy/mcphub/pull/1756 · https://github.com/samanhappy/mcphub/pull/1765

#### Fixes

- Validate CLI tool arguments and bearer-key scope flags, preserve flag values and oversized numbers, and show subcommand help without running the command.
- Preserve supported server fields on JSON import and OAuth2 expiry on GraphQL server edits, and add the missing GraphQL SQL migration.
- Prevent long keep-alive and on-demand idle timers from firing early. Skip embedding sync when refreshed tools are unchanged and bound the cache of compiled output-schema validators.
- Report malformed batch entries individually, avoid double-decoding OpenAPI names, and preserve unrecognized boolean strings.
- Reject invalid activity cleanup ages, JSON body limits, group names, and bearer-key updates. Limit MCPB reinstall cleanup to the selected server’s extraction directory.

#### 摘要

MCPHub v1.3.11 对服务器环境变量和 HTTP 请求头值提供静态加密，并支持按标签或服务器缩小 `$smart` 的搜索范围。这个版本还加强了 CLI 输入校验，在导入和编辑时保留更多配置，并修复了长时间连接计时的问题。

#### 功能

- 使用 AES-256-GCM 加密存储的服务器环境变量和 HTTP 请求头值 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1732
- 支持按标签和服务器筛选 `$smart` 搜索结果 by @wuning159 in https://github.com/samanhappy/mcphub/pull/1720
- 将 Schedurly 加入 MCP 市场目录 by @louiejancevski in https://github.com/samanhappy/mcphub/pull/1746
- 新增中英文企业身份联合文档，涵盖 Keycloak 和 Casdoor 配置教程。https://github.com/samanhappy/mcphub/pull/1756 · https://github.com/samanhappy/mcphub/pull/1765

#### 修复

- 校验 CLI 工具调用参数和 Bearer 密钥的权限范围参数，正确保留选项值和超出安全范围的数字，并在请求帮助时只显示子命令帮助。
- 导入 JSON 时保留受支持的服务器字段，编辑 GraphQL 服务器时保留 OAuth2 到期时间，并补齐 GraphQL SQL 迁移。
- 修复长间隔保活和按需连接空闲计时器提前触发的问题。工具刷新后内容未变时跳过向量同步，并限制已编译的输出 Schema 校验器缓存大小。
- 逐项报告批处理中的无效条目，避免对 OpenAPI 名称重复解码，并保留无法识别为布尔值的字符串。
- 拒绝无效的活动清理天数、JSON 请求体大小限制、分组名称和 Bearer 密钥更新。重装 MCPB 时仅清理目标服务器的解包目录。

#### New Contributors

- @FFXFF1 made their first contribution in #1717
- @louiejancevski made their first contribution in #1746
- @bimboooo55 made their first contribution in #1739

#### References

- docs: add Keycloak and Casdoor federation tutorials by @samanhappy in https://github.com/samanhappy/mcphub/pull/1765
- fix(keep-alive): cap keepAliveInterval at the largest timer delay by @pacocartones in https://github.com/samanhappy/mcphub/pull/1763
- fix(cli): reject non-object --params-json values in call by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1762
- fix(cli): do not treat other flag values as --arg or --env in servers add by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1761
- fix(cli): reject malformed call arguments by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1759
- docs: add EN/ZH Enterprise Identity Federation documentation by @samanhappy in https://github.com/samanhappy/mcphub/pull/1756
- fix(on-demand): honor idleTimeoutMs beyond the largest timer delay by @pacocartones in https://github.com/samanhappy/mcphub/pull/1747
- feat: add Schedurly MCP server to the market catalog by @louiejancevski in https://github.com/samanhappy/mcphub/pull/1746
- fix(cli): keep `install --env` values from being read as the server name by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1742
- fix(batch): report non-object entries as failed items instead of answering 500 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1741
- fix(openapi): stop decoding group and tool names a second time by @pacocartones in https://github.com/samanhappy/mcphub/pull/1740
- fix(mcp): skip embedding sync on unchanged modern tools refresh by @bimboooo55 in https://github.com/samanhappy/mcphub/pull/1739
- fix(openapi): keep unrecognized boolean strings instead of sending false by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1738
- fix(cli): reject `keys create` scope flags the access type would drop by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1737
- fix(cli): keep `servers add --arg` values from being read as add flags by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1736
- fix(graphql): add servers.graphql SQL migration and preserve OAuth2 expiresAt on edit by @samanhappy in https://github.com/samanhappy/mcphub/pull/1735
- fix(activity): reject an invalid daysOld on cleanup instead of deleting 30 days by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1734
- fix(ui): keep accepted server fields when importing servers from JSON by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1733
- feat(security): encrypt server env and header values at rest with AES-256-GCM by @samanhappy in https://github.com/samanhappy/mcphub/pull/1732
- feat(smart-routing): add tag and server filtering for $smart search by @wuning159 in https://github.com/samanhappy/mcphub/pull/1720
- fix(validator): deduplicate and bound compiled AJV outputSchema validators by @FFXFF1 in https://github.com/samanhappy/mcphub/pull/1717
- fix(config): reject an invalid routing.jsonBodyLimit instead of locking every JSON route by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1711
- fix(groups): reject empty or non-string group names on create and update by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1707
- fix(cli): print command help for `<command> --help` instead of running it by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1705
- fix(keys): validate name and enabled types when updating a bearer key by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1704
- fix(mcpb): only remove this server's extract directory on reinstall, not every name sharing its prefix by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1703
- fix(cli): keep unsafe integers and overflowing numbers as strings in call arguments by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1697
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.10...v1.3.11

---

### 1.3.10 (2026-12-09)

#### Summary

MCPHub v1.3.10 expands integration options with predefined GraphQL queries exposed as MCP tools, upstream OAuth Client ID Metadata Document (CIMD) support for eligible HTTPS installations, and the Floo MCP server in the market catalog. It also adds best-effort auditing of local password sign-in attempts in PostgreSQL mode, a bilingual Enterprise RBAC guide, and a CLI routing fix that prevents cache commands and commands with leading global flags from starting the server unexpectedly.

#### Features

- Add a GraphQL server type that exposes predefined named queries as MCP tools, with dashboard configuration. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1663
- Identify MCPHub to supporting upstream OAuth authorization servers using a Client ID Metadata Document (CIMD) for eligible HTTPS installations. by @albertorizzi in https://github.com/samanhappy/mcphub/pull/1729
- Add the Floo MCP server to the market catalog. by @pdonohoe02 in https://github.com/samanhappy/mcphub/pull/1719
- Add best-effort audit logging for local password sign-in attempts in PostgreSQL mode without failing sign-in when audit writes fail. by @wuning159 in https://github.com/samanhappy/mcphub/pull/1685
- Add a bilingual Enterprise RBAC guide and an Enterprise navigation link. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1730

#### Fixes

- Route `mcphub cache` and commands with leading global flags to the CLI instead of unexpectedly starting the server. by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1710

#### 摘要

MCPHub v1.3.10 扩展了集成能力：可将预定义 GraphQL 查询暴露为 MCP 工具，为符合条件的 HTTPS 部署提供上游 OAuth 客户端 ID 元数据文档（CIMD）支持，并在市场目录中加入 Floo MCP 服务器。本版本还新增 PostgreSQL 模式下本地密码登录尝试的尽力而为审计记录、双语企业 RBAC 指南，并修复 CLI 路由问题，避免缓存命令及带前置全局参数的命令意外启动服务器。

#### 功能

- 新增 GraphQL 服务器类型，将预定义的具名查询暴露为 MCP 工具，并支持通过管理界面配置。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1663
- 为符合条件的 HTTPS 部署提供客户端 ID 元数据文档（CIMD），用于向支持该机制的上游 OAuth 授权服务器标识 MCPHub。 by @albertorizzi in https://github.com/samanhappy/mcphub/pull/1729
- 在市场目录中新增 Floo MCP 服务器。 by @pdonohoe02 in https://github.com/samanhappy/mcphub/pull/1719
- 新增 PostgreSQL 模式下本地密码登录尝试的尽力而为审计记录，审计写入失败不会导致登录失败。 by @wuning159 in https://github.com/samanhappy/mcphub/pull/1685
- 新增双语企业 RBAC 指南及 Enterprise 导航入口。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1730

#### 修复

- 将 `mcphub cache` 及带前置全局参数的命令正确路由至 CLI，避免意外启动服务器。 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1710

#### New Contributors

- @pdonohoe02 made their first contribution in #1719
- @albertorizzi made their first contribution in #1729

#### References

- docs(rbac): add bilingual Enterprise RBAC guide and Enterprise navbar link by @samanhappy in https://github.com/samanhappy/mcphub/pull/1730
- feat(oauth): identify MCPHub with a Client ID Metadata Document upstream by @albertorizzi in https://github.com/samanhappy/mcphub/pull/1729
- feat: add Floo MCP server to the market catalog by @pdonohoe02 in https://github.com/samanhappy/mcphub/pull/1719
- fix(cli): route `mcphub cache` and leading global flags to the CLI by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1710
- feat(audit): audit PostgreSQL local password sign-in attempts by @wuning159 in https://github.com/samanhappy/mcphub/pull/1685
- feat: add graphql server type with predefined operations by @samanhappy in https://github.com/samanhappy/mcphub/pull/1663
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.9...v1.3.10

---

### 1.3.9 (2026-12-08)

#### Summary

MCPHub v1.3.9 tightens authentication and connection resilience across the hub. OAuth bearer tokens are now bound to their resource audience, expired OAuth links report a clear error, authorization redirects keep the configured base path, and upgrades gain a migration for the new resource column. Skills can be imported from a zip archive, and an opt-in multi-strategy `InboundIdentityStrategy` SPI lets external identity providers plug into the auth pipeline. The release also fixes dashboard auth middleware hangs, adds timeouts for cloud catalog and Azure OpenAI embedding requests, corrects activity date filtering, and resolves a set of smaller API correctness issues.

#### Features

- Import a Skill from a zip archive by @adembilge in https://github.com/samanhappy/mcphub/pull/1664
- Add a pluggable multi-strategy `InboundIdentityStrategy` SPI for external identity providers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1724

#### Fixes

- Enforce the dedicated `audit.export` permission on the export route and UI by @samanhappy in https://github.com/samanhappy/mcphub/pull/1726
- Add an upgrade migration for the `oauth_tokens.resource` column by @samanhappy in https://github.com/samanhappy/mcphub/pull/1725
- Fall back to the legacy handshake when the automatic negotiation probe fails by @samanhappy in https://github.com/samanhappy/mcphub/pull/1723
- Time out MCPRouter catalog requests by @pacocartones in https://github.com/samanhappy/mcphub/pull/1715
- Stop decoding prompt names a second time by @pacocartones in https://github.com/samanhappy/mcphub/pull/1713
- Ignore a `lang` query parameter that is not a string by @pacocartones in https://github.com/samanhappy/mcphub/pull/1712
- Time out Azure OpenAI embedding requests by @pacocartones in https://github.com/samanhappy/mcphub/pull/1709
- Apply `startDate` or `endDate` when only one is given by @pacocartones in https://github.com/samanhappy/mcphub/pull/1708
- Answer 400 for an unparseable `startDate` or `endDate` by @pacocartones in https://github.com/samanhappy/mcphub/pull/1706
- Await the dashboard auth middleware so failures answer 500 instead of hanging by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1702
- Keep `BASE_PATH` in the `/oauth/authorize` login redirect by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1701
- Report an expired OAuth link instead of Server Not Found by @yztutu in https://github.com/samanhappy/mcphub/pull/1695
- Bind OAuth bearer tokens to the resource audience by @n0namer in https://github.com/samanhappy/mcphub/pull/1667
- Don't request `openid` when no scopes are configured or discovered by @sniwas in https://github.com/samanhappy/mcphub/pull/1625

#### 摘要

MCPHub v1.3.9 重点收紧认证并提升连接稳定性：OAuth Bearer Token 现在绑定到资源受众，过期的 OAuth 链接会返回明确错误，授权重定向会保留配置的 BASE_PATH，升级时也会为新的 resource 列执行迁移。本版本支持通过 zip 压缩包导入 Skill，并新增可选的多策略 `InboundIdentityStrategy` SPI，让外部身份提供方接入认证流程。同时修复了仪表盘认证中间件挂起、云目录与 Azure OpenAI 嵌入请求缺少超时、活动记录日期过滤等问题，并解决了一批较小的 API 正确性缺陷。

#### 功能

- 支持通过 zip 压缩包导入 Skill by @adembilge in https://github.com/samanhappy/mcphub/pull/1664
- 新增可插拔的多策略 `InboundIdentityStrategy` SPI，用于接入外部身份提供方 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1724

#### 修复

- 审计日志导出路由与界面改用独立的 `audit.export` 权限 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1726
- 为 `oauth_tokens.resource` 列补充升级迁移 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1725
- 自动协商探测失败时回退到旧版握手 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1723
- 为 MCPRouter 目录请求增加超时 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1715
- 不再对提示词名称重复解码 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1713
- 忽略非字符串类型的 `lang` 查询参数 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1712
- 为 Azure OpenAI 嵌入请求增加超时 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1709
- 仅提供 `startDate` 或 `endDate` 时也能正确过滤活动记录 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1708
- `startDate` 或 `endDate` 无法解析时返回 400 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1706
- 等待仪表盘认证中间件完成，失败时返回 500 而非挂起 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1702
- `/oauth/authorize` 登录重定向保留 `BASE_PATH` by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1701
- OAuth 链接过期时明确提示，而不是显示 Server Not Found by @yztutu in https://github.com/samanhappy/mcphub/pull/1695
- 将 OAuth Bearer Token 绑定到资源受众 by @n0namer in https://github.com/samanhappy/mcphub/pull/1667
- 未配置或未发现 scope 时不再请求 `openid` by @sniwas in https://github.com/samanhappy/mcphub/pull/1625

#### New Contributors

- @adembilge made their first contribution in #1664
- @yztutu made their first contribution in #1695
- @n0namer made their first contribution in #1667

#### References

- fix(audit): enforce dedicated audit.export permission on export route and UI by @samanhappy in https://github.com/samanhappy/mcphub/pull/1726
- fix(oauth): add upgrade migration for oauth_tokens.resource column by @samanhappy in https://github.com/samanhappy/mcphub/pull/1725
- feat(auth): add multi-strategy InboundIdentityStrategy SPI by @samanhappy in https://github.com/samanhappy/mcphub/pull/1724
- fix(negotiation): fall back to the legacy handshake when the auto probe fails by @samanhappy in https://github.com/samanhappy/mcphub/pull/1723
- fix(cloud): time out the MCPRouter catalog requests by @pacocartones in https://github.com/samanhappy/mcphub/pull/1715
- fix(prompts): stop decoding prompt names a second time by @pacocartones in https://github.com/samanhappy/mcphub/pull/1713
- fix(i18n): ignore a lang query parameter that is not a string by @pacocartones in https://github.com/samanhappy/mcphub/pull/1712
- fix(smart-routing): time out Azure OpenAI embedding requests by @pacocartones in https://github.com/samanhappy/mcphub/pull/1709
- fix(activity): apply startDate or endDate when only one is given by @pacocartones in https://github.com/samanhappy/mcphub/pull/1708
- fix(activity): answer 400 for an unparseable startDate or endDate by @pacocartones in https://github.com/samanhappy/mcphub/pull/1706
- fix(auth): await the dashboard auth middleware so its failures answer 500 instead of hanging by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1702
- fix(oauth): keep BASE_PATH in the /oauth/authorize login redirect by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1701
- fix: report an expired OAuth link instead of Server Not Found by @yztutu in https://github.com/samanhappy/mcphub/pull/1695
- fix(oauth): bind bearer tokens to resource audience by @n0namer in https://github.com/samanhappy/mcphub/pull/1667
- feat(skills): import a Skill from a zip archive by @adembilge in https://github.com/samanhappy/mcphub/pull/1664
- fix(oauth): don't request openid when no scopes are configured or discovered by @sniwas in https://github.com/samanhappy/mcphub/pull/1625
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.8...v1.3.9

---

### 1.3.8 (2026-12-08)

#### Summary

MCPHub v1.3.8 makes groups a real authorization boundary: content published to a group is now readable by exactly the callers authorized for that group, and a key must hold a grant on the group itself to consume its publications. It also adds audit log export in JSONL and CSV, hides dashboard entries the caller's capabilities do not allow, and tells models on `initialize` when to reach for search and Code Mode. A long list of robustness fixes covers CLI flag handling, client config permissions, malformed and oversized JSON bodies, upstream registry timeouts, and embedding retry pacing.

#### Features

- Treat publication to a group as the grant for that group's Skills, prompts, and resources by @samanhappy in https://github.com/samanhappy/mcphub/pull/1688
- Export audit logs as JSONL or CSV from the API and the dashboard by @samanhappy in https://github.com/samanhappy/mcphub/pull/1687
- Hide dashboard directory entries and routes the caller's capability report does not allow by @samanhappy in https://github.com/samanhappy/mcphub/pull/1678
- Tell models on `initialize` when to use search and Code Mode on Smart Routing routes by @raman325 in https://github.com/samanhappy/mcphub/pull/1648

#### Fixes

- Stop decoding resource URIs a second time so resource toggles and custom descriptions apply by @pacocartones in https://github.com/samanhappy/mcphub/pull/1700
- Keep the existing file permissions when `install --to file` rewrites a client config by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1699
- Let `servers add --url` and `config set-token --bearer` reach their subcommand by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1698
- Answer 400 and 413 instead of 500 for malformed or oversized JSON bodies by @pacocartones in https://github.com/samanhappy/mcphub/pull/1696
- Accept every ASCII punctuation character in the password strength check by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1693
- Decode upstream stdio stderr as one UTF-8 stream so diagnostics keep non-ASCII text intact by @pacocartones in https://github.com/samanhappy/mcphub/pull/1692
- Honor `Retry-After` from OpenAI-compatible embedding providers by @pacocartones in https://github.com/samanhappy/mcphub/pull/1691
- Time out upstream MCP Registry requests after 8 seconds by @pacocartones in https://github.com/samanhappy/mcphub/pull/1690
- Honor delegated `audit.read` permission in the audit controller and dashboard by @samanhappy in https://github.com/samanhappy/mcphub/pull/1684

#### 摘要

MCPHub v1.3.8 让分组成为真正的授权边界：发布到某个分组的内容，现在只有被授权访问该分组的调用方才能读取，且 Bearer Key 必须持有该分组本身的授权才能消费其发布内容。本版本还新增了 JSONL 与 CSV 格式的审计日志导出，按能力报告隐藏当前调用方无权访问的控制台入口，并在 `initialize` 阶段告知模型何时该使用搜索与 Code Mode。此外还修复了一批稳定性问题，涵盖 CLI 参数处理、客户端配置文件权限、格式错误或超大的 JSON 请求体、上游 Registry 超时以及嵌入请求的重试节奏。

#### 功能

- 将"发布到分组"作为该分组 Skills、提示词与资源的授权依据 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1688
- 支持通过 API 与控制台将审计日志导出为 JSONL 或 CSV by @samanhappy in https://github.com/samanhappy/mcphub/pull/1687
- 根据能力报告隐藏当前调用方无权访问的控制台导航入口与路由 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1678
- 在 Smart Routing 路由的 `initialize` 阶段告知模型何时使用搜索与 Code Mode by @raman325 in https://github.com/samanhappy/mcphub/pull/1648

#### 修复

- 不再对资源 URI 重复解码，使资源开关与自定义描述设置生效 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1700
- `install --to file` 重写客户端配置时保留原文件权限 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1699
- 让 `servers add --url` 与 `config set-token --bearer` 正确传递到子命令 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1698
- 对格式错误或超大的 JSON 请求体返回 400/413 而非 500 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1696
- 密码强度校验接受全部 ASCII 标点字符 by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1693
- 将上游 stdio 的 stderr 作为单个 UTF-8 流解码，避免诊断信息中的非 ASCII 字符损坏 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1692
- 遵循 OpenAI 兼容嵌入服务返回的 `Retry-After` by @pacocartones in https://github.com/samanhappy/mcphub/pull/1691
- 上游 MCP Registry 请求在 8 秒后超时 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1690
- 审计控制器与控制台遵循委派的 `audit.read` 权限 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1684

#### New Contributors

- @Manoj7ar made their first contribution in #1694

#### References

- fix(servers): stop decoding resource URIs a second time by @pacocartones in https://github.com/samanhappy/mcphub/pull/1700
- fix(cli): keep the target file's permissions in `install --to file` by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1699
- fix(cli): let `servers add --url` and `config set-token --bearer` reach the subcommand by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1698
- fix(middlewares): answer 400/413 for malformed or oversized JSON bodies by @pacocartones in https://github.com/samanhappy/mcphub/pull/1696
- docs(config): document ALLOWED_ORIGINS and the update-check variables by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1694
- fix(auth): accept every ASCII punctuation character as a password special character by @Manoj7ar in https://github.com/samanhappy/mcphub/pull/1693
- fix(stdio): decode upstream stderr as one UTF-8 stream by @pacocartones in https://github.com/samanhappy/mcphub/pull/1692
- fix(smart-routing): honor Retry-After from OpenAI-compatible embedding errors by @pacocartones in https://github.com/samanhappy/mcphub/pull/1691
- fix(registry): time out upstream registry requests by @pacocartones in https://github.com/samanhappy/mcphub/pull/1690
- feat(authz): make group publication the grant for group routes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1688
- feat(audit): add JSONL and CSV audit log export API and dashboard buttons by @samanhappy in https://github.com/samanhappy/mcphub/pull/1687
- fix(audit): honor delegated audit.read permission in audit controller and UI by @samanhappy in https://github.com/samanhappy/mcphub/pull/1684
- ci: run static checks and sharded Jest jobs in parallel by @samanhappy in https://github.com/samanhappy/mcphub/pull/1680
- feat(nav): drive directory menus and routes from the capability report by @samanhappy in https://github.com/samanhappy/mcphub/pull/1678
- feat(smart-routing): advertise when to use search and Code Mode on initialize by @raman325 in https://github.com/samanhappy/mcphub/pull/1648
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.7...v1.3.8

---

### 1.3.7 (2026-12-06)

#### Summary

MCPHub v1.3.7 adds a pluggable dashboard role provider, management permission checks, and personal bearer keys scoped to selected servers. It also fixes OAuth consent and reconnection flows, improves compatibility with legacy MCP clients, and tightens Code Mode execution safeguards.

#### Features

- Support pluggable role providers for dashboard users by @samanhappy in https://github.com/samanhappy/mcphub/pull/1677
- Enforce management permissions and report available capabilities by @samanhappy in https://github.com/samanhappy/mcphub/pull/1670
- Restrict personal bearer keys to selected servers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1662

#### Fixes

- Authorize confidential OAuth clients at the consent step by @raman325 in https://github.com/samanhappy/mcphub/pull/1675
- Start shared OAuth authorization after disconnect when the upstream connects without authentication by @samanhappy in https://github.com/samanhappy/mcphub/pull/1674
- Relay elicitation requests from modern upstream servers to legacy MCP clients by @samanhappy in https://github.com/samanhappy/mcphub/pull/1669
- Add per-call deadlines in Code Mode and require explicit read-only metadata for read-only execution by @raman325 in https://github.com/samanhappy/mcphub/pull/1613

#### 摘要

MCPHub v1.3.7 支持为控制台接入可插拔的角色提供方，新增管理操作权限检查，并允许将个人 Bearer Key 的访问权限限定在指定服务器。本版本还修复了 OAuth 同意和重连流程，改善了旧版 MCP 客户端的兼容性，并加强了 Code Mode 的执行保护。

#### 功能

- 支持通过可插拔的角色提供方为控制台用户分配角色 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1677
- 检查管理操作权限并报告可用能力 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1670
- 支持将个人 Bearer Key 的访问权限限定在指定服务器 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1662

#### 修复

- 在 OAuth 同意环节完成机密客户端的授权 by @raman325 in https://github.com/samanhappy/mcphub/pull/1675
- 断开连接后，若上游以未认证状态连接，则启动共享 OAuth 授权 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1674
- 将新版上游服务器的交互请求（elicitation）转发给旧版 MCP 客户端 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1669
- 为 Code Mode 的每次调用设置执行时限，并要求只读执行必须有明确的只读元数据 by @raman325 in https://github.com/samanhappy/mcphub/pull/1613

#### New Contributors

- @raman325 made their first contribution in #1613

#### References

- feat(users): drive dashboard roles from a pluggable role provider by @samanhappy in https://github.com/samanhappy/mcphub/pull/1677
- docs(readme): add Code Mode to features and documentation table by @raman325 in https://github.com/samanhappy/mcphub/pull/1676
- fix(oauth): authorize confidential clients at the consent step by @raman325 in https://github.com/samanhappy/mcphub/pull/1675
- fix: start shared OAuth authorization after disconnect when upstream connects unauthenticated by @samanhappy in https://github.com/samanhappy/mcphub/pull/1674
- feat(authz): add management permission gates and capability reporting by @samanhappy in https://github.com/samanhappy/mcphub/pull/1670
- fix(mcp): relay modern upstream elicitation to legacy clients by @samanhappy in https://github.com/samanhappy/mcphub/pull/1669
- feat(auth): scope personal bearer keys to selected servers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1662
- fix(code-mode): add per-call deadlines and fail closed on read-only metadata by @raman325 in https://github.com/samanhappy/mcphub/pull/1613
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.6...v1.3.7

---

### 1.3.6 (2026-12-05)

#### Summary

This release strengthens MCPHub's security and extensibility with a unified authorization engine, stricter permission enforcement across routes and cached content, and request-scoped runtime strategies for per-request upstream connections. It also adds a PostgreSQL-backed transactional audit trail, Google Cloud Gemini embeddings via Application Default Credentials, group-bound built-in prompts and resources, and a dashboard extension registry, while simplifying advanced settings and improving file-staging discoverability. Together these changes make deployments easier to govern, extend, and operate while preserving existing Community authorization behavior.

#### Features

- Add a unified authorization engine and multi-strategy SPI with custom authorization strategies and request-scoped caching while preserving existing Community authorization behavior by @samanhappy in https://github.com/samanhappy/mcphub/pull/1655
- Add a multi-strategy request-scoped runtime SPI for upstream connections created and torn down per request, with per-request connection status shown in the dashboard by @samanhappy in https://github.com/samanhappy/mcphub/pull/1647
- Add a PostgreSQL-backed transactional configuration audit trail with an admin audit page, filtering, and retention settings by @wuning159 in https://github.com/samanhappy/mcphub/pull/1649
- Add Google Cloud Gemini embeddings through Application Default Credentials without requiring an API key by @vitaliytv in https://github.com/samanhappy/mcphub/pull/1654
- Bind built-in prompts and resources to MCP group routes so groups can expose these capabilities consistently by @samanhappy in https://github.com/samanhappy/mcphub/pull/1643
- Hide saved server environment variable and header values by default to reduce sensitive data exposure by @samanhappy in https://github.com/samanhappy/mcphub/pull/1646
- Annotate staged tools with mcpfile contract hints to improve discoverability for MCP clients and AI agents by @wuning159 in https://github.com/samanhappy/mcphub/pull/1620
- Add a dashboard extension registry that lets optional modules register pages, navigation, breadcrumbs, and translations by @samanhappy in https://github.com/samanhappy/mcphub/pull/1658

#### Fixes

- Restore dashboard tool call route precedence by @samanhappy in https://github.com/samanhappy/mcphub/pull/1666
- Prevent legacy content caches from outliving permission changes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1665
- Enforce prompt and resource action permissions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1661
- Count only built-in items linked to groups by @samanhappy in https://github.com/samanhappy/mcphub/pull/1656
- Collapse advanced server and tool settings by default to simplify configuration by @samanhappy in https://github.com/samanhappy/mcphub/pull/1652
- Enforce isolation between template configuration, cloud tools, and built-in read-only resources by @samanhappy in https://github.com/samanhappy/mcphub/pull/1651
- Enforce route scope, policy, session ownership, and replica consistency checks by @samanhappy in https://github.com/samanhappy/mcphub/pull/1650
- Fix read-only tool calls being rejected when BASE_PATH is set by @goul4rt in https://github.com/samanhappy/mcphub/pull/1645
- Bump react-router-dom from 7.18.2 to 7.18.7 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1642
- Bump @types/node from 24.6.2 to 26.6.11 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1641
- Bump supertest and its type definitions by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1640
- Bump express-rate-limit from 8.3.0 to 8.7.5 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1638

#### 摘要

此版本通过统一授权引擎、跨路由和缓存内容的更严格权限控制，以及面向按请求上游连接的请求级运行时策略，进一步强化了 MCPHub 的安全性与可扩展性。同时还新增基于 PostgreSQL 的事务化审计追踪、通过 Application Default Credentials 接入的 Google Cloud Gemini 嵌入、绑定到分组的内置提示词与资源，以及 Dashboard 扩展注册表，并简化了高级设置、增强了文件暂存能力的可发现性。这些改进让部署更易治理、扩展和运维，同时保持现有 Community 授权行为不变。

#### 功能

- 新增统一授权引擎与多策略 SPI，支持自定义授权策略和请求级缓存，并保持现有 Community 授权行为兼容 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1655
- 新增多策略请求级运行时 SPI，为按请求创建和销毁的上游连接提供支持，并在 Dashboard 中显示按请求连接状态 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1647
- 新增基于 PostgreSQL 的事务化配置审计追踪，包括管理员审计页面、筛选和保留期限设置 by @wuning159 in https://github.com/samanhappy/mcphub/pull/1649
- 通过 Application Default Credentials 接入 Google Cloud Gemini 嵌入，无需 API Key by @vitaliytv in https://github.com/samanhappy/mcphub/pull/1654
- 将内置提示词和资源绑定到 MCP 分组路由，使分组能够统一暴露这些能力 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1643
- 默认隐藏已保存的服务器环境变量和请求头值，减少敏感信息暴露 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1646
- 为启用文件暂存的工具补充 mcpfile 契约提示，提升 MCP 客户端和 AI Agent 的发现能力 by @wuning159 in https://github.com/samanhappy/mcphub/pull/1620
- 新增 Dashboard 扩展注册表，允许可选模块注册页面、导航、面包屑和翻译资源 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1658

#### 修复

- 恢复 Dashboard 工具调用路由的优先级 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1666
- 防止旧内容缓存在权限变更后继续生效 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1665
- 强制执行提示词和资源的操作权限 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1661
- 仅统计已绑定到分组的内置项目 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1656
- 默认折叠高级服务器和工具设置，简化配置界面 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1652
- 强制执行模板配置、云工具和内置只读资源之间的隔离 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1651
- 强制校验路由作用域、策略、会话归属和副本一致性 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1650
- 修复设置 BASE_PATH 后只读工具调用被拒绝的问题 by @goul4rt in https://github.com/samanhappy/mcphub/pull/1645
- 将 react-router-dom 从 7.18.2 升级到 7.18.7 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1642
- 将 @types/node 从 24.6.2 升级到 26.6.11 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1641
- 升级 supertest 及其类型定义 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1640
- 将 express-rate-limit 从 8.3.0 升级到 8.7.5 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1638

#### New Contributors

- @goul4rt made their first contribution in #1645
- @vitaliytv made their first contribution in #1654

#### References

- fix(routes): restore dashboard tool call route precedence by @samanhappy in https://github.com/samanhappy/mcphub/pull/1666
- fix(authz): prevent legacy content caches from outliving permissions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1665
- fix(authz): enforce prompt and resource action permissions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1661
- feat(frontend): add extension registry for optional dashboard modules by @samanhappy in https://github.com/samanhappy/mcphub/pull/1658
- fix: count only group-linked built-in items by @samanhappy in https://github.com/samanhappy/mcphub/pull/1656
- feat(authz): add unified authorization engine and multi-strategy SPI by @samanhappy in https://github.com/samanhappy/mcphub/pull/1655
- feat: add Google Cloud Gemini embeddings with ADC by @vitaliytv in https://github.com/samanhappy/mcphub/pull/1654
- fix(ui): collapse advanced server and tool settings by @samanhappy in https://github.com/samanhappy/mcphub/pull/1652
- fix(authz): enforce template config, cloud tool, and built-in read isolation by @samanhappy in https://github.com/samanhappy/mcphub/pull/1651
- fix(authz): enforce route scope, policy, session ownership, and replica parity by @samanhappy in https://github.com/samanhappy/mcphub/pull/1650
- feat(audit): add PostgreSQL transactional configuration audit trail by @wuning159 in https://github.com/samanhappy/mcphub/pull/1649
- feat(runtime): add multi-strategy request-scoped runtime SPI by @samanhappy in https://github.com/samanhappy/mcphub/pull/1647
- feat: hide saved server env and header values by default by @samanhappy in https://github.com/samanhappy/mcphub/pull/1646
- fix(auth): allow read-only tool calls when BASE_PATH is set by @goul4rt in https://github.com/samanhappy/mcphub/pull/1645
- feat(groups): bind built-in prompts and resources to MCP group routes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1643
- chore(deps-dev): bump react-router-dom from 7.18.2 to 7.18.7 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1642
- chore(deps-dev): bump @types/node from 24.6.2 to 26.6.11 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1641
- chore(deps-dev): bump supertest and @types/supertest by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1640
- chore(deps): bump express-rate-limit from 8.3.0 to 8.7.5 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1638
- feat(staging): annotate staged tools with mcpfile contract hints by @wuning159 in https://github.com/samanhappy/mcphub/pull/1620
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.5...v1.3.6

---

### 1.3.5 (2026-12-03)

#### Summary

MCPHub v1.3.5 gives operators finer-grained control: individual tools can opt out of result compression, trusted non-admin users can install their own stdio servers through a per-user permission, and Better Auth deployments can configure OIDC logout redirects. It also hardens upstream MCP 2026-07-28 discovery, makes fail-closed file staging errors actionable, attests official Docker release images with SBOMs, and adds a Japanese README.

#### Features

- Allow opting out of result compression per tool by @samanhappy in https://github.com/samanhappy/mcphub/pull/1627
- Let trusted non-admin users install their own stdio servers through a per-user permission by @samanhappy in https://github.com/samanhappy/mcphub/pull/1628
- Attest official Docker release images and publish SBOMs by @samanhappy in https://github.com/samanhappy/mcphub/pull/1632
- Add a Japanese README translation by @dgtlchika in https://github.com/samanhappy/mcphub/pull/1644

#### Fixes

- Support configurable OIDC logout redirects by @samanhappy in https://github.com/samanhappy/mcphub/pull/1626
- Tolerate omitted 2026-07-28 cache hints and isolate secondary discovery errors by @samanhappy in https://github.com/samanhappy/mcphub/pull/1631
- Make fail-closed file staging errors actionable without leaking secrets by @wuning159 in https://github.com/samanhappy/mcphub/pull/1621
- Bump codecov/codecov-action from 4 to 7 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1633
- Bump docker/setup-buildx-action from 3.12.0 to 4.4.1 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1634
- Bump actions/setup-node from 4 to 6 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1637
- Bump actions/checkout from 4 to 7 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1635
- Bump actions/cache from 4 to 6 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1636

#### 摘要

MCPHub v1.3.5 为运维者带来更细粒度的控制：单个工具可关闭结果压缩，受信任的非管理员用户可通过按用户授予的权限安装自己的 stdio 服务器，Better Auth 部署可配置 OIDC 登出重定向。本版本还加固了上游 MCP 2026-07-28 发现兼容性，让文件暂存的失败即拒绝（fail-closed）错误更具可操作性，为官方 Docker 镜像提供构建证明与 SBOM，并新增日文 README。

#### 功能

- 允许按工具关闭结果压缩 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1627
- 通过按用户授予的权限，允许受信任的非管理员用户安装自己的 stdio 服务器 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1628
- 为官方 Docker 发布镜像提供构建证明并发布 SBOM by @samanhappy in https://github.com/samanhappy/mcphub/pull/1632
- 新增日文 README 翻译 by @dgtlchika in https://github.com/samanhappy/mcphub/pull/1644

#### 修复

- 支持可配置的 OIDC 登出重定向 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1626
- 容忍省略的 2026-07-28 缓存提示，并隔离次要能力发现错误 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1631
- 让文件暂存的失败即拒绝（fail-closed）错误更具可操作性，同时避免泄露密钥 by @wuning159 in https://github.com/samanhappy/mcphub/pull/1621
- 将 codecov/codecov-action 从 4 更新至 7 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1633
- 将 docker/setup-buildx-action 从 3.12.0 更新至 4.4.1 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1634
- 将 actions/setup-node 从 4 更新至 6 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1637
- 将 actions/checkout 从 4 更新至 7 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1635
- 将 actions/cache 从 4 更新至 6 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1636

#### New Contributors

- @dgtlchika made their first contribution in #1644

#### References

- docs: add Japanese README (README.ja.md) by @dgtlchika in https://github.com/samanhappy/mcphub/pull/1644
- chore(deps): bump actions/setup-node from 4 to 6 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1637
- chore(deps): bump actions/cache from 4 to 6 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1636
- chore(deps): bump actions/checkout from 4 to 7 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1635
- chore(deps): bump docker/setup-buildx-action from 3.12.0 to 4.4.1 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1634
- chore(deps): bump codecov/codecov-action from 4 to 7 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1633
- feat(ci): attest official Docker releases and publish SBOMs by @samanhappy in https://github.com/samanhappy/mcphub/pull/1632
- fix: tolerate omitted 2026-07-28 cache hints and isolate secondary discovery errors by @samanhappy in https://github.com/samanhappy/mcphub/pull/1631
- feat(auth): add per-user allowStdioInstall permission decoupled from admin by @samanhappy in https://github.com/samanhappy/mcphub/pull/1628
- feat: allow per-tool result compression opt-out by @samanhappy in https://github.com/samanhappy/mcphub/pull/1627
- fix: support configurable OIDC logout redirects by @samanhappy in https://github.com/samanhappy/mcphub/pull/1626
- fix(staging): clarify fail-closed config errors and docs by @wuning159 in https://github.com/samanhappy/mcphub/pull/1621
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.4...v1.3.5

---

### 1.3.4 (2026-12-02)

#### Summary

MCPHub v1.3.4 lets non-admin users own and share Skills and lets users view their own tool calls. This release also adds directory reading for Skills, provides guidance for file staging and SSH pinning, caches Smart Routing query embeddings, and improves upstream OAuth compatibility for shared and personal servers.

#### Features

- Cache Smart Routing query embeddings by @wuning159 in https://github.com/samanhappy/mcphub/pull/1619
- Add file staging setup guidance and SSH pinning hints by @wuning159 in https://github.com/samanhappy/mcphub/pull/1618
- Let non-admin users own and share Skills by @samanhappy in https://github.com/samanhappy/mcphub/pull/1608
- Let users view their own tool calls by @samanhappy in https://github.com/samanhappy/mcphub/pull/1607
- Support SEP-2640 `resources/directory/read` for Skills by @seedfunded in https://github.com/samanhappy/mcphub/pull/1606

#### Fixes

- Improve upstream OAuth compatibility for shared and personal servers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1612
- Enforce workflow labels in the triage queue by @samanhappy in https://github.com/samanhappy/mcphub/pull/1611

#### 摘要

MCPHub v1.3.4 让非管理员用户也能拥有和共享 Skills，并允许用户查看自己的工具调用记录。此版本还为 Skills 增加目录读取支持，提供文件暂存配置和 SSH 固定提示，缓存 Smart Routing 查询的向量表示，并改善共享与个人服务器的上游 OAuth 兼容性。

#### 功能

- 缓存 Smart Routing 查询的向量表示 by @wuning159 in https://github.com/samanhappy/mcphub/pull/1619
- 添加文件暂存配置指引和 SSH 固定提示 by @wuning159 in https://github.com/samanhappy/mcphub/pull/1618
- 允许非管理员用户拥有和共享 Skills by @samanhappy in https://github.com/samanhappy/mcphub/pull/1608
- 允许用户查看自己的工具调用记录 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1607
- 为 Skills 支持 SEP-2640 的 `resources/directory/read` 操作 by @seedfunded in https://github.com/samanhappy/mcphub/pull/1606

#### 修复

- 改善共享与个人服务器的上游 OAuth 兼容性 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1612
- 强制执行分诊队列的工作流标签规则 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1611

#### New Contributors

- @seedfunded made their first contribution in #1606
- @wuning159 made their first contribution in #1618

#### References

- feat(search): cache Smart Routing query embeddings by @wuning159 in https://github.com/samanhappy/mcphub/pull/1619
- feat(ui): add file staging setup guidance and SSH pin hints by @wuning159 in https://github.com/samanhappy/mcphub/pull/1618
- docs: reuse ship for MCPHub PR follow-up by @samanhappy in https://github.com/samanhappy/mcphub/pull/1616
- Improve upstream OAuth compatibility for shared and personal servers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1612
- fix: enforce workflow labels in the triage queue by @samanhappy in https://github.com/samanhappy/mcphub/pull/1611
- feat(skills): let non-admin users own and share Skills by @samanhappy in https://github.com/samanhappy/mcphub/pull/1608
- feat(activity): let users view their own tool calls by @samanhappy in https://github.com/samanhappy/mcphub/pull/1607
- feat(skills): implement SEP-2640 resources/directory/read by @seedfunded in https://github.com/samanhappy/mcphub/pull/1606
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.3...v1.3.4

---

### 1.3.3 (2026-12-01)

#### Summary

MCPHub v1.3.3 adds reversible user suspension and lets groups expose skills through native skills, MCP tools, or both. It improves recovery from upstream MCP capability discovery failures, expands MCP Apps compatibility, and fixes social sign-in callbacks for deployments under a base path.

#### Features

- Add reversible user suspension by @samanhappy in https://github.com/samanhappy/mcphub/pull/1588
- Serve group skills as MCP tools with native/tools/both switch (BIAN-27) by @samanhappy in https://github.com/samanhappy/mcphub/pull/1587

#### Fixes

- Keep runtime logs single-line and structured by @samanhappy in https://github.com/samanhappy/mcphub/pull/1605
- Allow unauthenticated specification downloads by @samanhappy in https://github.com/samanhappy/mcphub/pull/1604
- Allow removing disabled servers from groups by @samanhappy in https://github.com/samanhappy/mcphub/pull/1603
- Recover from failed upstream MCP capability discovery by @samanhappy in https://github.com/samanhappy/mcphub/pull/1602
- Advertise MCP Apps capability under both extensions and experimental by @joseimsss in https://github.com/samanhappy/mcphub/pull/1600
- Avoid reconnecting idle personal servers on dashboard load by @samanhappy in https://github.com/samanhappy/mcphub/pull/1599
- Keep BASE_PATH in the default social sign-in callback URL by @sniwas in https://github.com/samanhappy/mcphub/pull/1591
- Tolerate empty-string JSON columns on servers by @rasanderoland in https://github.com/samanhappy/mcphub/pull/1586

#### 摘要

MCPHub v1.3.3 支持停用并恢复用户账号，并允许分组以原生技能、MCP 工具或两种方式同时提供技能。本版本还改进了上游 MCP 能力发现失败后的恢复，增强了 MCP Apps 兼容性，并修复了部署在子路径时的第三方登录回调问题。

#### 功能

- 支持停用并恢复用户账号 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1588
- 支持将分组技能作为 MCP 工具提供，并可选择 `native`、`tools` 或 `both` 模式（BIAN-27） by @samanhappy in https://github.com/samanhappy/mcphub/pull/1587

#### 修复

- 保持运行时日志为单行结构化格式 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1605
- 允许未登录用户下载 OpenAPI 规范 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1604
- 允许从分组移除已禁用的服务器 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1603
- 在上游 MCP 能力发现失败后恢复 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1602
- 同时在 `extensions` 和 `experimental` 中声明 MCP Apps 能力 by @joseimsss in https://github.com/samanhappy/mcphub/pull/1600
- 避免打开控制台时重新连接空闲的个人服务器 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1599
- 在默认第三方登录回调 URL 中保留 `BASE_PATH` by @sniwas in https://github.com/samanhappy/mcphub/pull/1591
- 兼容服务器记录中以空字符串存储的 JSON 字段 by @rasanderoland in https://github.com/samanhappy/mcphub/pull/1586

#### New Contributors

- @rasanderoland made their first contribution in #1586
- @sniwas made their first contribution in #1591
- @joseimsss made their first contribution in #1600

#### References

- Keep runtime logs single-line and structured by @samanhappy in https://github.com/samanhappy/mcphub/pull/1605
- fix(openapi): allow unauthenticated specification downloads by @samanhappy in https://github.com/samanhappy/mcphub/pull/1604
- fix: allow removing disabled servers from groups by @samanhappy in https://github.com/samanhappy/mcphub/pull/1603
- fix: recover from failed upstream MCP capability discovery by @samanhappy in https://github.com/samanhappy/mcphub/pull/1602
- fix: advertise MCP Apps capability under both extensions and experimental by @joseimsss in https://github.com/samanhappy/mcphub/pull/1600
- fix: avoid reconnecting idle personal servers on dashboard load by @samanhappy in https://github.com/samanhappy/mcphub/pull/1599
- fix(auth): keep BASE_PATH in the default social sign-in callback URL by @sniwas in https://github.com/samanhappy/mcphub/pull/1591
- feat: add reversible user suspension by @samanhappy in https://github.com/samanhappy/mcphub/pull/1588
- feat(skills): serve group skills as MCP tools with native/tools/both switch (BIAN-27) by @samanhappy in https://github.com/samanhappy/mcphub/pull/1587
- fix(db): tolerate empty-string JSON columns on servers by @rasanderoland in https://github.com/samanhappy/mcphub/pull/1586
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.2...v1.3.3

---

### 1.3.2 (2026-11-28)

#### Summary

v1.3.2 hardens authentication and container security while shipping the first phase of an opt-in Code Mode sandbox for smart routing. Sessions are now bound strictly by `ssoUserId`, refreshed OAuth tokens persist reliably outside request transactions, and critical CVEs in dependencies and the Docker image are resolved. On the product side, the dashboard gains per-server and per-tool file staging editors, bearer API keys support expiry with isolated last-used tracking, servers can declare repository and documentation links, and on-demand servers with an empty tool cache now wake correctly on `tools/call`.

#### Features

- Add an opt-in Code Mode JavaScript sandbox (Phase 1) to smart routing.
- Add per-server and per-tool file staging editors to the dashboard.
- Add expiry and isolated last-used tracking for bearer API keys.
- Add optional repository and documentation links for servers.
- Unify issue and pull request coordination skills into a single local-first workflow.

#### Fixes

- Bind Better Auth sessions strictly by `ssoUserId` to prevent cross-user session access.
- Persist refreshed OAuth tokens outside the request transaction so refreshes survive rollbacks.
- Resolve critical CVEs in dependencies and the Docker image build.
- Wake unambiguous empty-cache on-demand servers on `tools/call`.
- Harden built-in prompt substitution and clean up proxychains temporary configuration files.
- Explain the HTTPS and domain requirement for passkeys instead of reporting no browser support.
- Centralize embedding sync scheduling for more reliable background synchronization.
- Polish authenticated loading states in the UI.

#### 摘要

v1.3.2 强化了认证与容器安全，并交付了智能路由中可选的 Code Mode 沙箱第一阶段。会话现在严格按 `ssoUserId` 绑定，刷新后的 OAuth 令牌会可靠地持久化到请求事务之外，依赖与 Docker 镜像中的严重 CVE 也已修复。产品侧，仪表盘新增了按服务端与按工具的文件暂存编辑器，Bearer API 密钥支持过期时间并隔离记录最后使用时间，服务端可以声明仓库与文档链接，而工具缓存为空的按需服务端在收到 `tools/call` 时能够正确唤醒。

#### 功能

- 智能路由新增可选的 Code Mode JavaScript 沙箱（第一阶段）。
- 仪表盘新增按服务端和按工具的文件暂存编辑器。
- Bearer API 密钥支持过期时间，并隔离记录最后使用时间。
- 服务端可以声明可选的仓库与文档链接。
- 将 Issue 与 Pull Request 协调技能统一为本地优先的单一流程。

#### 修复

- 严格按 `ssoUserId` 绑定 Better Auth 会话，防止跨用户会话访问。
- 将刷新后的 OAuth 令牌持久化到请求事务之外，避免回滚导致刷新丢失。
- 修复依赖与 Docker 镜像构建中的严重 CVE。
- 工具缓存为空的按需服务端在 `tools/call` 时能够正确唤醒。
- 加固内置提示词替换，并清理 proxychains 临时配置文件。
- 对 passkey 明确说明 HTTPS 与域名要求，而不是报告浏览器不支持。
- 统一嵌入同步调度，提升后台同步的可靠性。
- 优化登录后的加载状态显示。

#### New Contributors

- @p1ngouin-bga made their first contribution in #1552
- @Goldloli made their first contribution in #1520

#### References

- fix: harden built-in prompt substitution and proxychains temp config cleanup by @samanhappy in https://github.com/samanhappy/mcphub/pull/1584
- fix(passkeys): explain HTTPS and domain requirement instead of reporting no browser support by @samanhappy in https://github.com/samanhappy/mcphub/pull/1581
- feat(auth): add bearer key expiry and isolated last-used tracking by @samanhappy in https://github.com/samanhappy/mcphub/pull/1580
- refactor(embeddings): centralize embedding sync scheduling by @samanhappy in https://github.com/samanhappy/mcphub/pull/1579
- docs(agents): tighten owner:decision gate and expand standing PR approval by @samanhappy in https://github.com/samanhappy/mcphub/pull/1578
- fix(test): synchronize Code Mode concurrency test by @samanhappy in https://github.com/samanhappy/mcphub/pull/1576
- chore: add read-only GitHub queue inspection by @samanhappy in https://github.com/samanhappy/mcphub/pull/1575
- fix(ui): polish authenticated loading states by @samanhappy in https://github.com/samanhappy/mcphub/pull/1574
- docs(skills): refine coordinator guardrails, UI screenshot gate, and deduplicate SKILL.md by @samanhappy in https://github.com/samanhappy/mcphub/pull/1573
- feat(smart-routing): add opt-in Code Mode JS sandbox (Phase 1) by @samanhappy in https://github.com/samanhappy/mcphub/pull/1572
- docs(skills): refine github-coordinator and github-worker workflow by @samanhappy in https://github.com/samanhappy/mcphub/pull/1571
- feat(staging): add per-server and per-tool file staging dashboard editors by @samanhappy in https://github.com/samanhappy/mcphub/pull/1570
- fix(mcp): wake unambiguous empty-cache on-demand servers on tools/call by @samanhappy in https://github.com/samanhappy/mcphub/pull/1569
- fix(auth): bind Better Auth sessions strictly by ssoUserId by @samanhappy in https://github.com/samanhappy/mcphub/pull/1568
- fix(docker): resolve critical CVEs in dependencies and image build by @samanhappy in https://github.com/samanhappy/mcphub/pull/1566
- refactor(skills): simplify github coordination for local-first workflow by @samanhappy in https://github.com/samanhappy/mcphub/pull/1564
- feat(skills): unify issue and pull request coordination by @samanhappy in https://github.com/samanhappy/mcphub/pull/1561
- feat(skills): add issue coordinator and end-to-end worker by @samanhappy in https://github.com/samanhappy/mcphub/pull/1560
- docs: organize issue workflow by next-action owner by @samanhappy in https://github.com/samanhappy/mcphub/pull/1559
- docs(staging): align the guide with the shipped settings panel by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1557
- docs: reserve needs-owner for actionable maintainer decisions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1554
- docs: establish human-agent issue triage and execution workflow by @samanhappy in https://github.com/samanhappy/mcphub/pull/1553
- fix(oauth): persist refreshed tokens outside the request transaction by @p1ngouin-bga in https://github.com/samanhappy/mcphub/pull/1552
- feat(servers): add optional repository and documentation links by @Goldloli in https://github.com/samanhappy/mcphub/pull/1520
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.1...v1.3.2

---

### 1.3.1 (2026-11-25)

#### Summary

MCPHub v1.3.1 makes the MCPHub Registry the default Market catalog, adds personal upstream OAuth during client sign-in, and ships a redesigned settings page, server add/edit modal, and navigation. It also fixes Market paging and Registry card polish, and stabilizes capability snapshot fingerprints.

#### Features

- Use MCPHub Registry as the default Market catalog by @samanhappy in https://github.com/samanhappy/mcphub/pull/1519
- Redesign settings UI/UX with draft state and context split by @samanhappy in https://github.com/samanhappy/mcphub/pull/1521
- Highlight newly discovered tools on the server list by @ykakade in https://github.com/samanhappy/mcphub/pull/1522
- Complete personal upstream OAuth during client sign-in by @samanhappy in https://github.com/samanhappy/mcphub/pull/1546
- Redesign server add/edit modal with segmented navigation by @samanhappy in https://github.com/samanhappy/mcphub/pull/1547
- Reorganize sidebar menus, account popover, route guards, and modal portals by @samanhappy in https://github.com/samanhappy/mcphub/pull/1548

#### Fixes

- Refresh bundled market catalog and Elasticsearch settings by @samanhappy in https://github.com/samanhappy/mcphub/pull/1517
- Persist Market page size preference across reloads by @samanhappy in https://github.com/samanhappy/mcphub/pull/1545
- Polish Registry cards and pagination by @samanhappy in https://github.com/samanhappy/mcphub/pull/1549
- Ignore inherited HOSTNAME in capability snapshot fingerprints by @11113127 in https://github.com/samanhappy/mcphub/pull/1551

#### 摘要

MCPHub v1.3.1 将 MCPHub Registry 设为默认的 Market 目录，支持在客户端登录时完成个人上游 OAuth，并带来重新设计的设置页面、服务器添加/编辑弹窗和导航。同时修复了 Market 分页与 Registry 卡片细节，并稳定了能力快照指纹。

#### 功能

- 使用 MCPHub Registry 作为默认 Market 目录 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1519
- 重新设计设置页面的 UI/UX，支持草稿状态并拆分上下文 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1521
- 在服务器列表中高亮新发现的工具 by @ykakade in https://github.com/samanhappy/mcphub/pull/1522
- 在客户端登录时完成个人上游 OAuth by @samanhappy in https://github.com/samanhappy/mcphub/pull/1546
- 重新设计服务器添加/编辑弹窗，采用分段导航 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1547
- 重组侧边栏菜单、账户弹出层、路由守卫和弹窗挂载 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1548

#### 修复

- 刷新内置 Market 目录和 Elasticsearch 设置 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1517
- 在刷新后保留 Market 每页数量偏好 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1545
- 优化 Registry 卡片和分页 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1549
- 在能力快照指纹中忽略继承的 HOSTNAME by @11113127 in https://github.com/samanhappy/mcphub/pull/1551

#### New Contributors

- @ykakade made their first contribution in #1522

#### References

- fix: ignore inherited HOSTNAME in capability snapshot fingerprints by @11113127 in https://github.com/samanhappy/mcphub/pull/1551
- fix(market): polish Registry cards and pagination by @samanhappy in https://github.com/samanhappy/mcphub/pull/1549
- refactor(nav): reorganize sidebar menus, account popover, route guards, and modal portals by @samanhappy in https://github.com/samanhappy/mcphub/pull/1548
- feat(servers): redesign server add/edit modal with segmented navigation by @samanhappy in https://github.com/samanhappy/mcphub/pull/1547
- feat(oauth): complete personal upstream OAuth during client sign-in by @samanhappy in https://github.com/samanhappy/mcphub/pull/1546
- fix(market): persist Market page size preference across reloads by @samanhappy in https://github.com/samanhappy/mcphub/pull/1545
- feat(ui): highlight newly discovered tools on the server list by @ykakade in https://github.com/samanhappy/mcphub/pull/1522
- feat(settings): redesign settings UI/UX, draft state, and context split by @samanhappy in https://github.com/samanhappy/mcphub/pull/1521
- feat: use MCPHub Registry as the default Market catalog by @samanhappy in https://github.com/samanhappy/mcphub/pull/1519
- fix: refresh bundled market catalog and Elasticsearch settings by @samanhappy in https://github.com/samanhappy/mcphub/pull/1517
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.3.0...v1.3.1

---

### 1.3.0 (2026-11-21)

#### Summary

MCPHub v1.3.0 introduces two major capabilities. **🧩 Agent Skills** lets administrators import and publish multi-file skills on global or group MCP endpoints, where compatible clients can discover and load them. **📁 File Staging** lets supported stdio tools work with uploaded client files and return generated files through one-time download links. This release also adds server tags with search and filtering and fixes bearer key scope enforcement on OpenAPI routes.

#### Features

- **🧩 Agent Skills over MCP** — Import skills from local folders, GitHub, or skills.sh and publish them to global or group MCP endpoints. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1508
- **📁 File Staging** — Upload files through browser links, manage staging in the dashboard, and access staging tools through $smart. by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1513
- feat: add server tags with search and a tag filter by @cogalanemre in https://github.com/samanhappy/mcphub/pull/1507

#### Fixes

- fix: honor bearer key scopes on OpenAPI routes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1510
- fix(staging): resolve shared credential targets before runtime version by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1512
- fix(ui): keep language menu labels on one line by @samanhappy in https://github.com/samanhappy/mcphub/pull/1515

#### 摘要

MCPHub v1.3.0 带来两项主要能力。**🧩 Agent Skills** 支持管理员导入多文件技能，并发布到全局或分组 MCP 端点，供兼容客户端发现和加载。**📁 File Staging（文件暂存）** 让受支持的 stdio 工具处理客户端上传的文件，并通过一次性下载链接交付生成的文件。本版本还新增了服务器标签搜索与筛选，并修复了 OpenAPI 路由的 Bearer Key 权限校验。

#### 功能

- **🧩 Agent Skills**：从本地目录、GitHub 或 skills.sh 导入技能，并发布到全局或分组 MCP 端点。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1508
- **📁 File Staging（文件暂存）**：支持通过浏览器链接上传文件，在管理界面配置暂存，并通过 `$smart` 调用暂存工具。 by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1513
- 新增服务器标签，支持搜索和按标签筛选 by @cogalanemre in https://github.com/samanhappy/mcphub/pull/1507

#### 修复

- 让 OpenAPI 路由遵守 Bearer Key 的权限范围 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1510
- 在确定运行时版本前解析 Staging 的共享凭据目标 by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1512
- 语言菜单标签保持单行显示 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1515

#### New Contributors

- @cogalanemre made their first contribution in #1507

#### References

- fix(ui): keep language menu labels on one line by @samanhappy in https://github.com/samanhappy/mcphub/pull/1515
- feat(staging): browser upload links, settings UI, and $smart exposure (#1056) by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1513
- fix(staging): resolve shared credential targets before runtime version by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1512
- fix: honor bearer key scopes on OpenAPI routes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1510
- feat: host and publish Agent Skills over MCP by @samanhappy in https://github.com/samanhappy/mcphub/pull/1508
- feat: add server tags with search and a tag filter by @cogalanemre in https://github.com/samanhappy/mcphub/pull/1507
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.2.6...v1.3.0

---

### 1.2.6 (2026-11-18)

#### Summary

MCPHub v1.2.6 adds passkey sign-in for local accounts, personal OAuth for OpenAPI servers, and a setting for the HTTP listen address. It also fixes concurrent OAuth and PostgreSQL operations, corrects endpoint URLs in the dashboard, and uses neutral colors for zero counts.

#### Features

- Support personal OAuth for OpenAPI servers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1503
- Add passkey (WebAuthn) sign-in for local accounts by @thangnm93 in https://github.com/samanhappy/mcphub/pull/1500
- Add `MCPHUB_HOST` to configure the HTTP listen address by @santal-fuego in https://github.com/samanhappy/mcphub/pull/1478

#### Fixes

- Serialize concurrent queries on each PostgreSQL QueryRunner by @samanhappy in https://github.com/samanhappy/mcphub/pull/1505
- Use neutral colors for zero counts by @samanhappy in https://github.com/samanhappy/mcphub/pull/1504
- Show endpoint URLs that reach the running server in the dashboard by @santal-fuego in https://github.com/samanhappy/mcphub/pull/1480
- Prevent concurrent OAuth flows from overwriting pending authorization by @Rahulsharma0810 in https://github.com/samanhappy/mcphub/pull/1465

#### 摘要

MCPHub v1.2.6 新增本地账户通行密钥登录、OpenAPI 服务器个人 OAuth，以及 HTTP 监听地址配置。本次更新还修复了 OAuth 和 PostgreSQL 的并发问题，纠正了仪表盘显示的端点 URL，并将零计数改为中性色。

#### 功能

- 支持 OpenAPI 服务器使用个人 OAuth 授权 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1503
- 支持本地账户使用通行密钥（WebAuthn）登录 by @thangnm93 in https://github.com/samanhappy/mcphub/pull/1500
- 新增 `MCPHUB_HOST`，用于配置 HTTP 监听地址 by @santal-fuego in https://github.com/samanhappy/mcphub/pull/1478

#### 修复

- 将同一个 PostgreSQL QueryRunner 上的并发查询改为串行执行 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1505
- 零计数使用中性色显示 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1504
- 修正仪表盘中的端点 URL，使其指向正在运行的服务 by @santal-fuego in https://github.com/samanhappy/mcphub/pull/1480
- 防止并发 OAuth 流程覆盖待处理的授权状态 by @Rahulsharma0810 in https://github.com/samanhappy/mcphub/pull/1465

#### New Contributors

- @thangnm93 made their first contribution in #1500

#### References

- fix(db): serialize concurrent queries per postgres QueryRunner by @samanhappy in https://github.com/samanhappy/mcphub/pull/1505
- fix(ui): use neutral colors for zero counts by @samanhappy in https://github.com/samanhappy/mcphub/pull/1504
- feat: support personal OAuth for OpenAPI servers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1503
- refactor(mcp): split service handlers and lifecycle management by @samanhappy in https://github.com/samanhappy/mcphub/pull/1501
- feat(auth): add passkey (WebAuthn) sign-in for local accounts by @thangnm93 in https://github.com/samanhappy/mcphub/pull/1500
- fix(dashboard): show endpoint URLs that reach the running server by @santal-fuego in https://github.com/samanhappy/mcphub/pull/1480
- feat(server): add MCPHUB_HOST to set the HTTP listen address by @santal-fuego in https://github.com/samanhappy/mcphub/pull/1478
- fix(oauth): prevent concurrent flows overwriting pendingAuthorization by @Rahulsharma0810 in https://github.com/samanhappy/mcphub/pull/1465
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.2.5...v1.2.6

---

### 1.2.5-build.2 (2026-11-18)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.2.5-build.1 (2026-11-17)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.2.5 (2026-11-16)

#### Summary

v1.2.5 adds opt-in OpenAI-compatible tool names and the first backend/API implementation of file staging for configured stdio tools. It also prevents unnecessary list-change notification loops and makes language/theme controls visually consistent.

#### Features

- Add optional OpenAI-compatible tool names in System Settings, disabled by default. Reconnect clients after changing the setting. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1498
- Add opt-in file staging for configured stdio tools, including upload, status, and download tools. This release delivers the backend/API; browser upload UI and Smart Routing integration remain future work. by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1491

#### Fixes

- Avoid list-change notification loops when upstream lists have not changed. by @Harbor404 in https://github.com/samanhappy/mcphub/pull/1483
- Unify button styles and icon sizes in language and theme controls. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1492
- Upgrade note: deployments using `DB_SYNCHRONIZE=false` must apply `docs/migrations/0006-file-staging.sql` and `docs/migrations/0007-tool-name-compatibility.sql` before upgrading.

#### 摘要

v1.2.5 新增默认关闭的 OpenAI 兼容工具名称选项，并首次交付针对已配置 stdio 工具的文件暂存后端/API。同时修复上游列表未变化时的重复通知循环，统一语言与主题切换控件的视觉样式。

#### 功能

- 在系统设置中新增 OpenAI 兼容工具名称选项，默认关闭；修改后需重新连接客户端。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1498
- 为已配置的 stdio 工具提供可选文件暂存能力，包含上传、状态查询和下载工具。本次交付后端/API，浏览器上传界面和智能路由集成将在后续实现。 by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1491

#### 修复

- 修复上游列表未变化时反复触发列表变更通知的问题。 by @Harbor404 in https://github.com/samanhappy/mcphub/pull/1483
- 统一语言与主题切换控件的按钮样式和图标尺寸。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1492
- 升级提示：使用 `DB_SYNCHRONIZE=false` 的部署必须在升级前执行 `docs/migrations/0006-file-staging.sql` 和 `docs/migrations/0007-tool-name-compatibility.sql`。

#### New Contributors

- @Harbor404 made their first contribution in #1483

#### References

- feat: add opt-in OpenAI-compatible tool names by @samanhappy in https://github.com/samanhappy/mcphub/pull/1498
- fix: unify button styles and icon sizes in LanguageSwitch and ThemeSwitch components by @samanhappy in https://github.com/samanhappy/mcphub/pull/1492
- feat(staging): file staging for stdio tools — PR1 backend and API (#1056) by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1491
- fix: avoid list-change loops when upstream lists are unchanged by @Harbor404 in https://github.com/samanhappy/mcphub/pull/1483
- docs: add file staging design for #1056 by @SAXEM1997 in https://github.com/samanhappy/mcphub/pull/1471
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.2.4...v1.2.5

---

### 1.2.4-build.3 (2026-11-16)

Dockerfile 维护
- feat(healthcheck,skills): 全量标准化 Healthcheck 规约体系与智能体部署时序推导引擎

---

### 1.2.4-build.2 (2026-11-16)

rootfs 维护
- fix(addons): resolve upstream runtime parameter discrepancies and configuration faults

---

### 1.2.4-build.1 (2026-11-15)

rootfs 维护
- refactor(addons): complete repository-wide config streamlining, zero-option TZ, and entrypoint timezone fallback
- refactor(addons): streamline runtime configuration, adopt zero-option TZ, and migrate to supervisor socket

---

### 1.2.4 (2026-11-14)

#### Summary

This release improves upstream MCP discovery, database recovery, and imported OpenAPI tool compatibility. It discovers all pages of upstream capabilities, bounds database reconnection initialization, and normalizes nullable input schemas. It also updates Hono and improves Windows test compatibility.

#### Fixes

- Discover all pages of upstream tools, prompts, resources, and resource templates so later-page capabilities remain available. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1487
- Bound database reconnection initialization and cleanup, isolate late completions, and keep health probes responsive during recovery. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1485
- Normalize imported OpenAPI nullable input schemas while preserving required fields and validation constraints. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1482
- Update Hono from 4.13.11 to 4.13.16. by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1488
- Adjust POSIX-specific test assertions and skips for Windows hosts. by @santal-fuego in https://github.com/samanhappy/mcphub/pull/1479

#### 摘要

本版本改进了上游 MCP 能力发现、数据库恢复及导入 OpenAPI 工具的兼容性。现在会发现上游能力的所有分页，为数据库重连初始化设置超时，并规范化允许空值的输入 schema。同时更新了 Hono，并改善了 Windows 测试兼容性。

#### 修复

- 发现上游工具、提示词、资源及资源模板的所有分页，确保后续页面中的能力可用。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1487
- 为数据库重连初始化和清理设置超时，隔离延迟完成的操作，并保持恢复期间的健康探针可响应。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1485
- 规范化导入 OpenAPI 中允许空值的输入 schema，同时保留必填字段和校验约束。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1482
- 将 Hono 从 4.13.11 更新至 4.13.16。 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1488
- 调整 Windows 主机上的 POSIX 专属测试断言和跳过规则。 by @santal-fuego in https://github.com/samanhappy/mcphub/pull/1479

#### New Contributors

- @santal-fuego made their first contribution in #1479

#### References

- chore(deps): bump hono from 4.13.11 to 4.13.16 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1488
- fix: discover all upstream MCP list pages by @samanhappy in https://github.com/samanhappy/mcphub/pull/1487
- fix: bound database reconnection initialization by @samanhappy in https://github.com/samanhappy/mcphub/pull/1485
- fix: normalize imported OpenAPI nullable schemas by @samanhappy in https://github.com/samanhappy/mcphub/pull/1482
- test: let POSIX-only assertions pass or skip on Windows hosts by @santal-fuego in https://github.com/samanhappy/mcphub/pull/1479
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.2.3...v1.2.4

---

### 1.2.3 (2026-11-11)

#### Summary

This release adds group-scoped personal API keys for tighter agent access control and improves upstream compatibility and recovery. It enables resource reads through upstream resource templates, reports missing personal OAuth authorization during tool discovery, and restores personal runtimes on the next request after an upstream session is lost.

#### Features

- Restrict personal API keys to selected groups, with scope controls in the dashboard. Existing unrestricted keys retain their behavior. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1470

#### Fixes

- Route `resources/read` requests through matching upstream resource templates when the URI is absent from the static resource list, while respecting group resource selections. by @pauldev20 in https://github.com/samanhappy/mcphub/pull/1472
- Return an actionable authorization error when missing personal OAuth leaves no tools available during discovery. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1469
- Recover personal runtimes on the next request after an upstream reports a missing session, without automatically replaying the failed operation. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1467

#### 摘要

本版本新增个人 API Key 的分组范围控制，便于精细限制 Agent 的访问权限，并改进上游兼容性和故障恢复。支持通过上游资源模板读取资源，在工具发现阶段明确提示缺失的个人 OAuth 授权，并在上游会话丢失后的下一次请求中恢复个人运行时。

#### 功能

- 支持将个人 API Key 限制为仅访问选定分组，并在控制台提供范围设置；现有不受限密钥保持原有行为。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1470

#### 修复

- 当 URI 未列入静态资源列表时，通过匹配的上游资源模板路由 `resources/read` 请求，并遵守分组资源选择限制。by @pauldev20 in https://github.com/samanhappy/mcphub/pull/1472
- 当缺失个人 OAuth 授权导致工具发现无可用工具时，返回包含明确处理提示的授权错误。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1469
- 上游报告会话不存在后，在下一次请求中恢复个人运行时，且不自动重放失败的操作。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1467

#### New Contributors

- @pauldev20 made their first contribution in #1472

#### References

- fix: route resources/read through upstream resource templates by @pauldev20 in https://github.com/samanhappy/mcphub/pull/1472
- feat: restrict personal API keys to allowed groups by @samanhappy in https://github.com/samanhappy/mcphub/pull/1470
- fix: report missing personal OAuth during tool discovery by @samanhappy in https://github.com/samanhappy/mcphub/pull/1469
- fix: recover personal runtimes after upstream session loss by @samanhappy in https://github.com/samanhappy/mcphub/pull/1467
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.2.2...v1.2.3

---

### 1.2.2-build.4 (2026-11-09)

rootfs 维护
- refactor: 全量升级 v3 map 对象化映射架构与零软链重构，修复 README 下载量徽章

---

### 1.2.2-build.3 (2026-11-09)

Dockerfile + rootfs 维护
- feat(migration,healthcheck): 引入一次性迁移延迟清理状态机与双轨精准探活机制
- refactor(storage): 适配 HA 新版 addon_config 存储隔离架构并重构 map 权限矩阵

---

### 1.2.2-build.2 (2026-11-09)

CI 工作流维护
- chore(changelog): 全面规范全插件更新日志格式并为 Release 流水线注入语法自愈沙盒 [skip-rebuild]

---

### 1.2.2-build.1 (2026-11-08)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.2.2 (2026-11-07)

#### Summary

MCPHub v1.2.2 makes credentials and application access easier to manage with credential copying, optional remembered OAuth consent, and application revocation. It also adds configurable forward-auth JWT headers and fixes dynamic OAuth registration credential persistence and stale embedding writes.

#### Features

- Copy personal credentials between compatible servers, with overwrite confirmation and independent copies. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1455
- Read forward-auth JWTs from a configurable header, including Cloudflare Access headers. by @FlavienKlr in https://github.com/samanhappy/mcphub/pull/1457
- Optionally remember OAuth consent and let users revoke authorized applications; confirmation on every authorization remains the default. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1461

#### Fixes

- Prevent stale embedding batches from writing after server cleanup or document embedding configuration changes. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1460
- Correctly persist dynamically registered OAuth client credentials and secret expiry from client metadata. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1463

#### 摘要

MCPHub v1.2.2 新增个人凭据复制、可选的 OAuth 授权记忆和应用授权撤销，让凭据与应用访问更易管理。同时支持自定义转发认证 JWT 请求头，并修复动态 OAuth 注册凭据持久化和过期嵌入批次写入问题。

#### 功能

- 支持在兼容服务器之间复制个人凭据，覆盖前需确认，复制后的凭据独立保存。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1455
- 支持从自定义请求头读取转发认证 JWT，适配 Cloudflare Access 等场景。by @FlavienKlr in https://github.com/samanhappy/mcphub/pull/1457
- 可选择记忆 OAuth 授权，并允许用户撤销已授权应用；默认仍在每次授权时要求确认。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1461

#### 修复

- 防止服务器清理或文档嵌入配置变更后，过期的嵌入批次再次写入数据。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1460
- 修复从客户端元数据持久化动态注册 OAuth 客户端凭据及密钥有效期的问题。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1463

#### New Contributors

- @FlavienKlr made their first contribution in #1457

#### References

- fix: persist dynamic OAuth registration credentials from client metadata by @samanhappy in https://github.com/samanhappy/mcphub/pull/1463
- feat(oauth): remember consent and support application revocation by @samanhappy in https://github.com/samanhappy/mcphub/pull/1461
- fix: prevent stale embedding writes after cleanup and config changes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1460
- feat(auth): read the forward-auth JWT from a configurable header by @FlavienKlr in https://github.com/samanhappy/mcphub/pull/1457
- feat: copy personal credentials between compatible servers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1455
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.2.1...v1.2.2

---

### 1.2.1 (2026-11-03)

#### Summary

MCPHub v1.2.1 improves upstream connection stability and OpenAPI parameter compatibility, adds narrowly scoped Fake-IP exceptions, and restores Authorization passthrough through an explicit administrator opt-in. It also refreshes package versions more promptly after reinstall or reload and updates dependencies.

#### Features

- Add admin-managed Fake-IP exceptions scoped to an upstream server and exact hostname for SSE and Streamable HTTP connections. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1446
- Document one-click deployment options in the Docker deployment guide. by @cosark in https://github.com/samanhappy/mcphub/pull/1454

#### Fixes

- Restore upstream Authorization passthrough through an explicit admin opt-in, disabled by default; requires a separate MCPHub authentication header and trusted upstream configuration, and remains unavailable in hosted mode. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1453
- Refresh package versions and update hints promptly after Reinstall or Reload. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1451
- Preserve upstream connections when changing tool, prompt or resource settings, avoiding duplicate stdio processes while servers are connecting. by @11113127 in https://github.com/samanhappy/mcphub/pull/1449
- Handle nullable and union tool schemas in OpenAPI and convert scalar array inputs correctly; affected generated operations now use POST with a JSON body. by @OsamaAnsar in https://github.com/samanhappy/mcphub/pull/1447
- Update runtime and development dependencies, including OpenAI, Hugging Face tokenizers, uuid, tailwind-merge, i18next-browser-languagedetector and concurrently.

#### 摘要

MCPHub v1.2.1 改进上游连接稳定性和 OpenAPI 参数兼容性，新增精确限定范围的 Fake-IP 例外，并允许管理员显式启用 Authorization 透传。同时优化重新安装或重新加载后的包版本刷新，并更新依赖。

#### 功能

- 新增由管理员管理的 Fake-IP 例外，按上游服务器和精确主机名限定 SSE 与 Streamable HTTP 连接。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1446
- 在 Docker 部署指南中补充一键部署选项。 by @cosark in https://github.com/samanhappy/mcphub/pull/1454

#### 修复

- 通过管理员显式启用恢复上游 Authorization 透传，默认关闭；需配置独立的 MCPHub 认证请求头及可信上游，托管模式仍不支持。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1453
- 重新安装或重新加载后及时刷新包版本和更新提示。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1451
- 修改工具、提示词或资源配置时保留上游连接，避免服务器连接过程中重复创建 stdio 进程。 by @11113127 in https://github.com/samanhappy/mcphub/pull/1449
- 修复 OpenAPI 对可空类型及联合类型工具参数的处理，并正确转换数组参数的单值输入；受影响的生成操作改用 POST 和 JSON 请求体。 by @OsamaAnsar in https://github.com/samanhappy/mcphub/pull/1447
- 更新运行时与开发依赖，包括 OpenAI、Hugging Face tokenizers、uuid、tailwind-merge、i18next-browser-languagedetector 和 concurrently。

#### New Contributors

- @cosark made their first contribution in #1454

#### References

- docs: present one-click deploy options in Docker deployment by @cosark in https://github.com/samanhappy/mcphub/pull/1454
- fix: restore Authorization passthrough with an admin opt-in by @samanhappy in https://github.com/samanhappy/mcphub/pull/1453
- fix: refresh package version promptly after reinstall and reload by @samanhappy in https://github.com/samanhappy/mcphub/pull/1451
- fix: preserve upstream connections on tool, prompt and resource config changes by @11113127 in https://github.com/samanhappy/mcphub/pull/1449
- fix(openapi): handle nullable and union tool parameters by @OsamaAnsar in https://github.com/samanhappy/mcphub/pull/1447
- feat: scope Fake-IP exceptions to upstream server and hostname by @samanhappy in https://github.com/samanhappy/mcphub/pull/1446
- chore(deps-dev): bump i18next-browser-languagedetector from 8.2.1 to 8.2.3 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1444
- chore(deps-dev): bump tailwind-merge from 3.6.0 to 3.7.0 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1442
- chore(deps): bump openai from 6.45.0 to 7.45.1 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1441
- chore(deps): bump @huggingface/tokenizers from 0.1.3 to 0.2.0 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1440
- chore(deps): bump uuid from 14.0.0 to 14.0.3 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1439
- chore(deps-dev): bump concurrently from 9.2.0 to 10.0.6 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1438
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.2.0...v1.2.1

---

### 1.2.0-build.3 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.2.0-build.2 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.2.0-build.1 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.2.0 (2026-11-01)

#### Summary

v1.2.0 introduces **experimental cluster support** through an opt-in PostgreSQL multi-replica mode. Multiple MCPHub instances can share configuration and credentials behind a load balancer, with configuration convergence, cross-node OAuth coordination, readiness checks and graceful HTTP draining. Docker Compose and Kubernetes examples help you evaluate the new deployment model. This release also improves personal credential handling and restores generic OIDC login with Better Auth 1.7.

#### Features

- **Experimental cluster / multi-replica mode (disabled by default):** enable `MCPHUB_REPLICA_MODE=true` to run multiple instances against shared PostgreSQL. Configuration changes converge every five seconds, stale configuration writes are rejected, and OAuth state, authorization-code consumption and credential refresh are coordinated across nodes.
- **Deployment and operations:** Docker Compose and Kubernetes examples include separate schema setup, two replicas and load-balancer affinity. Liveness/readiness checks, node/configuration diagnostics, metrics and graceful HTTP draining help operate replicas. Use shared persistent JWT and credential-encryption keys, run schema setup separately, and set `DB_SYNCHRONIZE=false` on serving nodes. See the [replica deployment guide](https://docs.mcphub.app/configuration/replicas).
- **Experimental boundaries:** MCP sessions, isolated upstream clients, cookie jars and local files remain process-local. Stateful clients require sticky routing and reinitialization after node loss; in-flight calls are neither migrated nor replayed. PostgreSQL and load-balancer high availability remain deployment responsibilities. Evaluate in a test environment before adopting this mode in production.
- Add documentation for the community-maintained Home Assistant app.

#### Fixes

- Restore generic OIDC login with Better Auth 1.7.
- Persist upstream OAuth expiry and renew personal tokens before use.
- Show safe personal credential previews for administrators.

#### 摘要

v1.2.0 新增**实验性集群支持**，通过显式启用的 PostgreSQL 多副本模式，让多个 MCPHub 实例在负载均衡器后共享配置与凭据，并提供配置同步、跨节点 OAuth 协调、就绪检查和 HTTP 优雅排空。配套 Docker Compose 与 Kubernetes 示例便于评估这一新的部署方式。本版本还改进了个人凭据处理，并恢复了 Better Auth 1.7 下的通用 OIDC 登录。

#### 功能

- **实验性集群 / 多副本模式（默认关闭）：** 设置 `MCPHUB_REPLICA_MODE=true`，即可让多个实例共享 PostgreSQL。配置变更每五秒同步，拒绝基于过期配置的写入，并跨节点协调 OAuth 状态、授权码消费与凭据刷新。
- **部署与运维支持：** 提供 Docker Compose 和 Kubernetes 示例，包含独立建库、双副本与负载均衡会话亲和性配置；增加存活/就绪检查、节点与配置诊断、指标及 HTTP 优雅排空。各副本需共享持久化 JWT 密钥与凭据加密密钥，单独执行表结构准备，并在服务节点设置 `DB_SYNCHRONIZE=false`。详见[多副本部署指南](https://docs.mcphub.app/zh/configuration/replicas)。
- **实验性能力边界：** MCP 会话、隔离上游客户端、Cookie 状态与本地文件仍属于单个进程。有状态客户端需要粘性路由，节点丢失后需重新初始化；执行中的调用不会迁移或重放。PostgreSQL 与负载均衡器的高可用仍由部署方保障。建议先在测试环境评估，再决定是否用于生产。
- 新增社区维护的 Home Assistant 应用文档。

#### 修复

- 恢复 Better Auth 1.7 下的通用 OIDC 登录。
- 持久化上游 OAuth 过期时间，并在使用前续期个人令牌。
- 为管理员展示安全的个人凭据预览。

#### New Contributors

- @HyperCriSiS made their first contribution in #1433

#### References

- fix: restore generic OIDC login with Better Auth 1.7 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1437
- fix: persist upstream OAuth expiry and renew personal tokens before use by @samanhappy in https://github.com/samanhappy/mcphub/pull/1435
- fix: show safe personal credential previews for administrators by @samanhappy in https://github.com/samanhappy/mcphub/pull/1434
- docs: add community-maintained Home Assistant app by @HyperCriSiS in https://github.com/samanhappy/mcphub/pull/1433
- feat: add opt-in PostgreSQL replica mode by @samanhappy in https://github.com/samanhappy/mcphub/pull/1431
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.15...v1.2.0

---

### 1.1.15 (2026-10-31)

#### Summary

MCPHub v1.1.15 adds user-group sharing, more flexible system bearer-key scopes, masked personal credential previews, and opt-in OAuth authorization relay for private brokers. It also improves catalog notifications and preserves upstream connections during group changes. **Breaking change: Node.js 22 or newer is now required; Node.js 20 users must upgrade before installing this release.**

#### Features

- Share servers and Group routes with administrator-managed user groups while retaining underlying server permissions and tool policies. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1429
- Identify saved personal credentials through masked previews on your own Credentials page. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1428
- Enable personal OAuth authorization relay for explicitly configured private brokers, with allowed HTTPS redirect origins. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1422
- Configure system bearer keys to allow everything except selected groups and servers. by @3431481073 in https://github.com/samanhappy/mcphub/pull/1413

#### Fixes

- Preserve upstream connections when Group membership or configuration changes. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1427
- Deliver tool, prompt, and resource catalog changes to modern MCP subscriptions. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1416
- Correct same-day new-contributor detection in release-note drafts. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1412
- Require Node.js 22+ and test Node.js 22/24 in CI. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1430
- Update multer to 2.5.0, undici to 7.30.1, Vite to 6.4.5, better-auth to 1.7.7, and Zod to 4.6.6.

#### 摘要

MCPHub v1.1.15 新增用户组共享、更灵活的系统 Bearer Key 权限范围、个人凭据脱敏预览，以及可选的私有代理 OAuth 授权中继。同时改进目录变更通知，并在修改 Group 时保留上游连接。**不兼容变更：运行环境最低要求提升至 Node.js 22；Node.js 20 用户须先升级运行环境，再安装此版本。**

#### 功能

- 支持向管理员维护的用户组共享服务器和 Group 路由，继续遵循底层服务器权限与工具策略。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1429
- 在自己的 Credentials 页面通过脱敏预览识别已保存的个人凭据。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1428
- 支持为显式配置的私有代理启用个人 OAuth 授权中继，并限制允许的 HTTPS 重定向来源。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1422
- 支持为系统 Bearer Key 配置“允许全部，但排除指定 Group 和服务器”的权限范围。by @3431481073 in https://github.com/samanhappy/mcphub/pull/1413

#### 修复

- 修改 Group 成员或配置时保留上游连接。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1427
- 向现代 MCP 订阅发送工具、提示词和资源目录的变更通知。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1416
- 修正发布说明草稿中同一天首次贡献者的识别逻辑。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1412
- 最低运行环境提升至 Node.js 22，并在 CI 中测试 Node.js 22/24。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1430
- 将 multer 更新至 2.5.0、undici 更新至 7.30.1、Vite 更新至 6.4.5、better-auth 更新至 1.7.7、Zod 更新至 4.6.6。

#### New Contributors

- @3431481073 made their first contribution in #1413

#### References

- chore!: require Node.js 22 and test Node.js 22/24 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1430
- feat: share servers and routes with user groups by @samanhappy in https://github.com/samanhappy/mcphub/pull/1429
- feat: show masked previews of personal credentials by @samanhappy in https://github.com/samanhappy/mcphub/pull/1428
- fix: preserve upstream connections on group changes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1427
- feat: relay personal OAuth authorization to private brokers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1422
- chore(deps-dev): bump zod from 4.4.3 to 4.6.6 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1421
- chore(deps): bump better-auth from 1.6.22 to 1.7.7 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1420
- chore(deps-dev): bump vite from 6.4.4 to 6.4.5 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1419
- chore(deps): bump undici from 7.29.1 to 7.30.1 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1418
- chore(deps): bump multer from 2.4.0 to 2.5.0 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1417
- fix: publish catalog changes to modern MCP subscriptions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1416
- feat(bearer-keys): add all-except exclude scope for system keys by @3431481073 in https://github.com/samanhappy/mcphub/pull/1413
- fix: detect same-day new contributors in release-notes draft by @samanhappy in https://github.com/samanhappy/mcphub/pull/1412
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.14...v1.1.15

---

### 1.1.14 (2026-10-29)

#### Summary

v1.1.14 makes MCPHub easier to govern and steadier in real-world deployments. Administrators can now enforce unified MCP tool access policies through a dedicated editor, provision and manage other users' personal credentials, and brand the dashboard with a custom name. On the reliability side, this release stops a UTF-8 BOM in `mcp_settings.json` from aborting startup on Windows, keeps bearer key group scopes intact when a group is renamed, eliminates repeated whole-catalog tokenization during status polling on the Servers page, and makes the dashboard language and Chinese community links resolve correctly.

#### Features

- Enforce unified MCP tool access policies, including a Settings → Tool access policies editor for administrators. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1399
- Let administrators provision, inspect, replace and delete other users' personal credentials from the Credentials page and the Users page. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1407
- Allow administrators to customize the dashboard name, applied immediately to the sidebar, header, login page and browser tab. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1411

#### Fixes

- Cache context definition token costs and refresh from content revisions, so the Servers page no longer re-tokenizes the whole catalog on every status poll. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1410
- Keep bearer key group scopes when a group is renamed, so existing keys stay valid and the old name does not inherit their access. by @jaeminbird in https://github.com/samanhappy/mcphub/pull/1406
- Use the resolved language for Chinese community links, so `zh-CN` and `zh-TW` get WeChat and the Chinese sponsorship QR code. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1405
- Let the browser locale win over the static `html lang` value, so fresh dashboard visits start in the user's language. by @myml in https://github.com/samanhappy/mcphub/pull/1404
- Keep key editor actions accessible while editing and align pagination and filter badge control sizes. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1401
- Strip a UTF-8 BOM when reading `mcp_settings.json`, so settings written by Windows PowerShell no longer abort startup. by @jaeminbird in https://github.com/samanhappy/mcphub/pull/1400

#### 摘要

v1.1.14 让 MCPHub 更易于治理，在真实部署中也更稳定。管理员现在可以通过专用编辑器统一实施 MCP 工具访问策略、为其他用户预置并管理个人凭据，还能自定义控制台名称。可靠性方面，本版本修复了 `mcp_settings.json` 带 UTF-8 BOM 时 Windows 启动失败、分组重命名后 Bearer 密钥丢失分组范围、Servers 页面每次状态轮询都重新对整个工具目录分词，以及控制台语言与中文社区链接解析不正确的问题。

#### 功能

- 统一实施 MCP 工具访问策略，并为管理员提供「设置 → 工具访问策略」编辑器。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1399
- 管理员可在凭据页面与用户页面为其他用户预置、查看状态、替换和删除个人凭据。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1407
- 管理员可自定义控制台名称，并立即应用到侧边栏、页头、登录页和浏览器标签页。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1411

#### 修复

- 缓存上下文定义的 token 开销并按内容修订号刷新，Servers 页面不再每次状态轮询都重新分词整个工具目录。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1410
- 分组重命名时保留 Bearer 密钥的分组范围，已有密钥继续有效，旧名称也不会继承其访问权限。 by @jaeminbird in https://github.com/samanhappy/mcphub/pull/1406
- 中文社区链接改用解析后的语言，`zh-CN` 与 `zh-TW` 正确显示微信与中文赞助二维码。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1405
- 浏览器语言优先于静态 `html lang` 值，首次访问控制台时即使用用户的语言。 by @myml in https://github.com/samanhappy/mcphub/pull/1404
- 编辑密钥时保持编辑器操作可用，并统一分页与筛选徽章控件的尺寸。 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1401
- 读取 `mcp_settings.json` 时去除 UTF-8 BOM，Windows PowerShell 写入的配置不再导致启动失败。 by @jaeminbird in https://github.com/samanhappy/mcphub/pull/1400

#### New Contributors

- @jaeminbird made their first contribution in #1400

#### References

- feat: allow customizing the dashboard name by @samanhappy in https://github.com/samanhappy/mcphub/pull/1411
- fix: cache context definition costs and avoid polling refetches by @samanhappy in https://github.com/samanhappy/mcphub/pull/1410
- feat: let admins manage users' personal credentials by @samanhappy in https://github.com/samanhappy/mcphub/pull/1407
- fix: keep bearer key group scopes when a group is renamed by @jaeminbird in https://github.com/samanhappy/mcphub/pull/1406
- fix: use resolved language for Chinese community links by @samanhappy in https://github.com/samanhappy/mcphub/pull/1405
- fix(i18n): let the browser locale win over the static html lang by @myml in https://github.com/samanhappy/mcphub/pull/1404
- fix: keep key editor actions accessible and align control sizes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1401
- fix: strip UTF-8 BOM when reading mcp_settings.json by @jaeminbird in https://github.com/samanhappy/mcphub/pull/1400
- feat: enforce unified MCP tool access policies by @samanhappy in https://github.com/samanhappy/mcphub/pull/1399
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.13...v1.1.14

---

### 1.1.13 (2026-10-28)

#### Summary

This release adds Bearer key resets that preserve permissions and improves personal credential binding migration and embedding provider compatibility.

#### Features

- Reset Bearer keys while preserving permissions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1396

#### Fixes

- Validate and independently migrate personal credential bindings by @samanhappy in https://github.com/samanhappy/mcphub/pull/1394
- Negotiate embedding encoding at runtime for better provider compatibility by @samanhappy in https://github.com/samanhappy/mcphub/pull/1398

#### 摘要

本版本支持在保留权限的同时重置 Bearer 密钥，并改进个人凭据绑定迁移及嵌入模型服务的兼容性。

#### 功能

- 支持在保留权限的同时重置 Bearer 密钥 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1396

#### 修复

- 校验并独立迁移个人凭据绑定 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1394
- 在运行时协商嵌入编码格式，提升服务提供商兼容性 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1398

#### References

- fix: negotiate embedding encoding at runtime by @samanhappy in https://github.com/samanhappy/mcphub/pull/1398
- feat: reset Bearer keys while preserving permissions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1396
- fix: validate and independently migrate personal credential bindings by @samanhappy in https://github.com/samanhappy/mcphub/pull/1394
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.12...v1.1.13

---

### 1.1.12 (2026-10-27)

#### Summary

This release strengthens personal-credential and Bearer key storage. Existing client tokens remain valid.

> [!WARNING]
> **Before upgrading, back up your database/settings and preserve the original personal-credential encryption key.** A database backup alone cannot recover bindings if that key is lost. See the [upgrade and recovery guide](https://docs.mcphub.app/configuration/credential-key-upgrade).

> [!CAUTION]
> **Bearer key hashing is a one-way migration.** After migration, do not run an older version against the migrated database/settings. Rollback requires restoring a pre-upgrade backup.

#### Fixes

- **Personal credentials (#1393):** Database mode no longer generates a local encryption key automatically. Configure `MCPHUB_CREDENTIAL_ENCRYPTION_KEY` or retain an existing valid key file; keep the same key across upgrades and instances. A database backup alone cannot recover bindings if the key is lost. See the [upgrade and recovery guide](https://docs.mcphub.app/configuration/credential-key-upgrade) for working deployments and lost-key recovery.
- **Bearer keys (#1387):** Store SHA-256 hashes instead of plaintext, with automatic migration at startup. Existing client tokens keep working; newly created tokens are returned only once. **After migration, do not run an older version against the migrated database/settings—restore a pre-upgrade backup to roll back.** When switching from file to database mode, run this version in file mode first or remove leftover plaintext keys from the source settings file.

#### 摘要

本版本增强个人凭据和 Bearer Key 的存储安全性，客户端已有令牌继续有效。

> [!WARNING]
> **升级前请备份数据库／配置文件，并保留原个人凭据加密密钥。** 密钥丢失后，仅有数据库备份无法恢复绑定。操作步骤见[升级与恢复指南](https://docs.mcphub.app/configuration/credential-key-upgrade)。

> [!CAUTION]
> **Bearer Key 哈希迁移不可逆。** 迁移后不可直接使用旧版本读取已迁移的数据库／配置，回滚必须恢复升级前的备份。

#### 修复

- **个人凭据（#1393）：** 数据库模式不再自动生成本地加密密钥，需配置 `MCPHUB_CREDENTIAL_ENCRYPTION_KEY` 或保留已有的有效密钥文件；升级和多实例部署必须使用同一密钥。密钥丢失后，仅有数据库备份无法恢复绑定。正常部署的升级步骤及密钥丢失后的处理方案见[升级与恢复指南](https://docs.mcphub.app/configuration/credential-key-upgrade)。
- **Bearer Key（#1387）：** 改为保存 SHA-256 哈希，启动时自动迁移已有明文密钥。客户端已有令牌继续有效，新建令牌仅在创建时返回一次。**迁移后不可直接用旧版本读取已迁移的数据库／配置，回滚需恢复升级前备份。** 从文件模式切换到数据库模式时，应先以文件模式运行新版本一次，或清除源配置文件遗留的明文密钥。

#### References

- fix: require persistent credential keys in database mode by @samanhappy in https://github.com/samanhappy/mcphub/pull/1393
- Store bearer keys as a SHA-256 hash instead of plaintext by @sragot in https://github.com/samanhappy/mcphub/pull/1387
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.11...v1.1.12

---

### 1.1.10 (2026-10-24)

#### Summary

MCPHub v1.1.10 makes upstream connections easier to inspect by displaying negotiated MCP protocol versions separately from server software versions. It also improves server list readability, shows complete descriptions on expanded cards, and keeps the About dialog usable on smaller screens.

#### Features

- Display each upstream MCP server’s negotiated protocol version alongside its transport, separately from its software version. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1379

#### Fixes

- Improve server list row layout to prevent token statistics from overlapping controls and reduce server name truncation. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1378
- Show the full, wrapped server description on expanded cards. by @atacolak in https://github.com/samanhappy/mcphub/pull/1377
- Keep the About dialog within the viewport, with a scrollable body, an accessible close button, and Escape support. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1376

#### 摘要

MCPHub v1.1.10 将协商后的 MCP 协议版本与服务器软件版本分开展示，方便查看上游连接信息。同时优化服务器列表的可读性，在展开的卡片中显示完整描述，并改善小屏幕下“关于”对话框的使用体验。

#### 功能

- 在传输方式旁显示各上游 MCP 服务器协商后的协议版本，与软件版本分开展示。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1379

#### 修复

- 优化服务器列表行布局，避免 Token 统计与控件重叠，并减少服务器名称被截断的情况。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1378
- 在展开的服务器卡片中显示完整描述，支持自动换行。by @atacolak in https://github.com/samanhappy/mcphub/pull/1377
- 将“关于”对话框限制在视口内，支持内容滚动、可访问的关闭按钮及 Escape 关闭。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1376

#### New Contributors

- @atacolak made their first contribution in #1377

#### References

- feat: display negotiated MCP protocol versions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1379
- fix(frontend): improve server list row layout by @samanhappy in https://github.com/samanhappy/mcphub/pull/1378
- fix(ui): show full server description on expanded cards by @atacolak in https://github.com/samanhappy/mcphub/pull/1377
- fix: keep about dialog within the viewport by @samanhappy in https://github.com/samanhappy/mcphub/pull/1376
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.9...v1.1.10

---

### 1.1.9 (2026-10-23)

#### Summary

MCPHub v1.1.9 makes large servers easier to manage with searchable bulk curation for tools, prompts, and resources plus a batch status API, and lets HTTP servers share one definition across regional or tenant endpoints through personal URL credential slots. It also forwards user-input elicitation for isolated legacy tool calls, adds the Vietnamese locale, stabilizes direct-route tool names across idle states, and unifies dark mode styling across dashboard forms and dialogs.

#### Features

- Add Vietnamese locale support by @hdkp81 in https://github.com/samanhappy/mcphub/pull/1363
- Support personal URL credential slots for HTTP servers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1368
- Forward elicitation for isolated legacy tool calls by @samanhappy in https://github.com/samanhappy/mcphub/pull/1370
- Add bulk tool curation and batch status API by @samanhappy in https://github.com/samanhappy/mcphub/pull/1372

#### Fixes

- Stabilize direct-route tool names across idle states by @samanhappy in https://github.com/samanhappy/mcphub/pull/1374
- Unify dark mode styling across dashboard forms and dialogs by @samanhappy in https://github.com/samanhappy/mcphub/pull/1375

#### 摘要

MCPHub v1.1.9 让大型服务器更易管理：支持对工具、提示词和资源进行可搜索的批量处理并新增批量状态 API，同时通过个人 URL 凭据槽位让 HTTP 服务器在区域或租户端点之间共用同一份定义。该版本还为隔离的旧版工具调用转发用户输入征求、新增越南语界面、稳定空闲状态下直连路由的工具名称，并统一仪表盘表单和对话框的深色模式样式。

#### 功能

- 新增越南语界面 by @hdkp81 in https://github.com/samanhappy/mcphub/pull/1363
- 为 HTTP 服务器新增个人 URL 凭据槽位 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1368
- 为隔离的旧版工具调用转发用户输入征求 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1370
- 新增批量工具管理和批量状态 API by @samanhappy in https://github.com/samanhappy/mcphub/pull/1372

#### 修复

- 稳定空闲状态下直连路由的工具名称 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1374
- 统一仪表盘表单和对话框的深色模式样式 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1375

#### New Contributors

- @hdkp81 made their first contribution in #1363

#### References

- fix: unify dark mode styling across dashboard forms and dialogs by @samanhappy in https://github.com/samanhappy/mcphub/pull/1375
- fix: stabilize direct-route tool names across idle states by @samanhappy in https://github.com/samanhappy/mcphub/pull/1374
- feat: add bulk tool curation and batch status API by @samanhappy in https://github.com/samanhappy/mcphub/pull/1372
- feat: forward elicitation for isolated legacy tool calls by @samanhappy in https://github.com/samanhappy/mcphub/pull/1370
- feat: support personal URL credential slots for HTTP servers by @samanhappy in https://github.com/samanhappy/mcphub/pull/1368
- Feature/vi locale by @hdkp81 in https://github.com/samanhappy/mcphub/pull/1363
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.8...v1.1.9

---

### 1.1.8 (2026-10-21)

#### Summary

MCPHub v1.1.8 adds opt-in local account self-registration and per-tool input-schema parameter hiding. It also improves connection-status feedback, preserves personal OAuth bindings during unrelated server edits, displays server-reported versions, and updates MCP SDK, Hono, and Vite dependencies.

#### Features

- Add opt-in local account self-registration by @samanhappy in https://github.com/samanhappy/mcphub/pull/1354
- Hide input-schema parameters per tool by @SelfRef in https://github.com/samanhappy/mcphub/pull/1343
- Show server-reported versions when runner package versions are unavailable by @samanhappy in https://github.com/samanhappy/mcphub/pull/1367

#### Fixes

- Refresh server status faster during connection changes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1355
- Preserve personal OAuth bindings during unrelated server edits by @samanhappy in https://github.com/samanhappy/mcphub/pull/1364
- Update MCP server SDK dependencies to 2.3.0 and server-legacy to 2.3.1, Hono to 4.13.11, and Vite to 6.4.4.

#### 摘要

MCPHub v1.1.8 新增可选开启的本地账号自助注册和按工具隐藏输入参数的功能，同时加快连接状态反馈，避免无关的服务器编辑影响个人 OAuth 绑定，展示服务端报告的版本，并更新 MCP SDK、Hono 和 Vite 依赖。

#### 功能

- 新增可选开启的本地账号自助注册 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1354
- 支持按工具隐藏输入 schema 中的参数 by @SelfRef in https://github.com/samanhappy/mcphub/pull/1343
- 无 runner 包版本时展示服务端报告的版本 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1367

#### 修复

- 加快连接变化期间的服务器状态刷新 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1355
- 在无关的服务器编辑中保留个人 OAuth 绑定 by @samanhappy in https://github.com/samanhappy/mcphub/pull/1364
- 将 MCP server SDK 更新至 2.3.0、server-legacy 更新至 2.3.1、Hono 更新至 4.13.11、Vite 更新至 6.4.4。

#### References

- fix: show server-reported version on server cards by @samanhappy in https://github.com/samanhappy/mcphub/pull/1367
- fix: keep personal OAuth bindings on unrelated server edits by @samanhappy in https://github.com/samanhappy/mcphub/pull/1364
- chore(deps): bump hono from 4.13.7 to 4.13.11 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1361
- chore(deps-dev): bump vite from 6.4.3 to 6.4.4 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1360
- chore(deps): bump @modelcontextprotocol/server from 2.1.0 to 2.3.0 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1359
- chore(deps): bump @modelcontextprotocol/server-legacy from 2.1.0 to 2.3.1 by @app/dependabot in https://github.com/samanhappy/mcphub/pull/1358
- fix: refresh server status faster during connection changes by @samanhappy in https://github.com/samanhappy/mcphub/pull/1355
- feat: add opt-in local account self-registration by @samanhappy in https://github.com/samanhappy/mcphub/pull/1354
- feat: hide input-schema parameters per tool by @SelfRef in https://github.com/samanhappy/mcphub/pull/1343
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.7...v1.1.8

---

### 1.1.7 (2026-10-19)

#### Summary

MCPHub v1.1.7 adds group-level instructions for MCP clients, optional Prometheus metrics, managed pruning for declarative settings, and an opt-in guard for high-risk tool-call arguments. It also improves OAuth registration and diagnostics, embedding token truncation, form parameter conversion, and tool-call troubleshooting.

#### Features

- Configure group instructions returned during MCP initialization, including smart group routes and multi-server groups.
- Enable Prometheus metrics with `ENABLE_METRICS=true`; optionally protect `/metrics` with a dedicated `METRICS_TOKEN` bearer credential.
- Use `MCPHUB_SETTINGS_SYNC=prune` to permanently remove deleted settings-managed servers and groups at startup while preserving unmanaged dashboard entries.
- Enable `TOOL_CALL_GUARD_ENABLED=true` to reject tool calls whose arguments match high-confidence malicious patterns before forwarding them upstream. This guard is disabled by default and provides pattern-based checks, not comprehensive protection.

#### Fixes

- Honor explicit OAuth redirect URIs during client registration, avoiding unintended fallback callbacks.
- Preserve useful OAuth failure diagnostics while continuing to sanitize credentials.
- Use `cl100k_base` when truncating text for supported OpenAI embedding models.
- Convert integer, number, and boolean array form parameters according to their item schemas.
- Include group, authenticated caller, and target tool context in tool-call error logs.
- Preserve hyphenated filenames and improve context-line parsing when compressing search results.

#### 摘要

MCPHub v1.1.7 新增供 MCP 客户端使用的分组指令、可选的 Prometheus 指标、声明式配置的托管条目清理，以及可主动启用的高风险工具调用参数防护。同时改进了 OAuth 注册与诊断、嵌入文本的令牌截断、表单参数转换和工具调用故障排查。

#### 功能

- 支持配置在 MCP 初始化时返回的分组指令，覆盖智能分组路由和多服务器分组。
- 通过 `ENABLE_METRICS=true` 启用 Prometheus 指标；可使用独立的 `METRICS_TOKEN` Bearer 凭据保护 `/metrics`。
- 通过 `MCPHUB_SETTINGS_SYNC=prune`，在启动时永久删除已从配置中移除的托管服务器和分组，同时保留非托管的控制台条目。
- 通过 `TOOL_CALL_GUARD_ENABLED=true`，在转发到上游前拒绝参数命中高置信恶意模式的工具调用。该防护默认关闭，提供基于模式的检查，不代表全面防护。

#### 修复

- OAuth 客户端注册遵循显式配置的重定向 URI，避免混入非预期的回退回调地址。
- 保留有助于排查 OAuth 失败的诊断信息，同时继续对凭据进行脱敏。
- 为受支持的 OpenAI 嵌入模型使用 `cl100k_base` 进行文本令牌截断。
- 根据元素类型定义转换表单中的整数、数字和布尔值数组参数。
- 在工具调用错误日志中补充分组、已认证调用者和目标工具上下文。
- 压缩搜索结果时保留含连字符的完整文件名，并改进上下文行解析。

#### New Contributors

- @Lay-quq made their first contribution in #1347
- @DSHCorrectover made their first contribution in #1299

#### References

- fix: honor explicit OAuth redirect URIs during registration by @samanhappy in https://github.com/samanhappy/mcphub/pull/1352
- fix: preserve sanitized OAuth failure diagnostics by @samanhappy in https://github.com/samanhappy/mcphub/pull/1351
- fix: use cl100k_base for OpenAI embedding truncation by @Lay-quq in https://github.com/samanhappy/mcphub/pull/1350
- fix: convert primitive array form parameters by item schema by @Lay-quq in https://github.com/samanhappy/mcphub/pull/1347
- feat: add managed pruning to declarative settings sync by @samanhappy in https://github.com/samanhappy/mcphub/pull/1346
- feat: expose optional Prometheus metrics endpoint by @samanhappy in https://github.com/samanhappy/mcphub/pull/1345
- feat: group-level instructions sent on initialize by @SelfRef in https://github.com/samanhappy/mcphub/pull/1340
- fix: include request context in tool call error logs by @samanhappy in https://github.com/samanhappy/mcphub/pull/1339
- fix(compression): keep a hyphenated file name whole when compressing search results by @pacocartones in https://github.com/samanhappy/mcphub/pull/1326
- feat: add opt-in pre-call guard for high-risk tool call arguments by @DSHCorrectover in https://github.com/samanhappy/mcphub/pull/1299
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.6...v1.1.7

---

### 1.1.6 (2026-10-18)

#### Summary

This release adds configurable Smart Routing paths while preserving existing `$smart` URLs. It also aligns Marketplace installation options with user permissions, fixes credential-slot saves when only the default shared OAuth identity is present, and improves Bearer authentication compatibility and update-check cache configuration handling.

#### Features

- Configure Smart Routing endpoints with `SMART_ROUTING_PATH`; existing `$smart` URLs remain supported.

#### Fixes

- Disable local command installations for non-admin users in Marketplace and Registry, with an explanation, while keeping supported remote installations available.
- Allow credential slots when OAuth contains only the default shared identity setting, and preserve credential bindings when renaming affected legacy servers.
- Accept the Bearer authentication scheme case-insensitively.
- Treat an empty update-check cache TTL as unset.

#### 摘要

本版本支持自定义智能路由路径，并继续兼容现有 `$smart` URL。同时，让市场安装选项与用户权限保持一致，修复仅存在默认共享 OAuth 身份设置时凭据槽无法保存的问题，并改进 Bearer 认证兼容性和更新检查缓存配置处理。

#### 功能

- 通过 `SMART_ROUTING_PATH` 自定义智能路由端点，继续支持现有 `$smart` URL。

#### 修复

- 在市场和注册表中为非管理员禁用本地命令安装并显示原因，保留受支持的远程安装。
- OAuth 仅包含默认共享身份设置时允许使用凭据槽，并在重命名受影响的旧服务器配置时保留凭据绑定。
- Bearer 认证方案名称支持大小写不敏感匹配。
- 将空的更新检查缓存 TTL 视为未设置。

#### References

- fix(changelog): treat an empty update-check cache TTL as unset by @pacocartones in https://github.com/samanhappy/mcphub/pull/1338
- fix(auth): accept the Bearer scheme case-insensitively by @pacocartones in https://github.com/samanhappy/mcphub/pull/1337
- fix: allow credential slots with default shared OAuth identity by @samanhappy in https://github.com/samanhappy/mcphub/pull/1335
- feat: support configurable smart routing paths by @samanhappy in https://github.com/samanhappy/mcphub/pull/1331
- fix: align marketplace installs with server permissions by @samanhappy in https://github.com/samanhappy/mcphub/pull/1330
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.5...v1.1.6

---

### 1.1.5 (2026-10-16)

#### Summary

MCPHub v1.1.5 adds Spanish localization and improves API validation and tool-list synchronization. Server-list requests with non-numeric pagination parameters now return HTTP 400, and clients are notified when a server is removed from a group so they can refresh the available tools.

#### Features

- Add Spanish (es) localization to the interface, with Español available in the language menu. by @arioko in https://github.com/samanhappy/mcphub/pull/1328

#### Fixes

- Return HTTP 400 for non-numeric page or limit parameters in server-list requests. by @pacocartones in https://github.com/samanhappy/mcphub/pull/1325
- Notify tool listeners when a server is removed from a group, allowing connected clients to refresh their tool lists. by @pacocartones in https://github.com/samanhappy/mcphub/pull/1324

#### 摘要

MCPHub v1.1.5 新增西班牙语界面，并改进 API 参数校验与工具列表同步。服务器列表请求中的分页参数为非数字时，现在会返回 HTTP 400；从分组移除服务器后，也会通知已连接的客户端刷新可用工具。

#### 功能

- 新增西班牙语（es）界面，可在语言菜单中选择 Español。 by @arioko in https://github.com/samanhappy/mcphub/pull/1328

#### 修复

- 当服务器列表请求的 page 或 limit 参数为非数字时，返回 HTTP 400。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1325
- 从分组移除服务器后通知工具监听器，使已连接的客户端能够刷新工具列表。 by @pacocartones in https://github.com/samanhappy/mcphub/pull/1324

#### New Contributors

- @pacocartones made their first contribution in #1325
- @arioko made their first contribution in #1328

#### References

- feat: add Spanish (es) localization by @arioko in https://github.com/samanhappy/mcphub/pull/1328
- fix(servers): answer 400 for a non-numeric page or limit on the server list by @pacocartones in https://github.com/samanhappy/mcphub/pull/1325
- fix(groups): notify tool listeners when a server is removed from a group by @pacocartones in https://github.com/samanhappy/mcphub/pull/1324
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.4...v1.1.5

---

### 1.1.4 (2026-10-15)

#### Summary

v1.1.4 expands personal upstream authentication with independent OAuth connections and credential slots in stdio arguments. It also improves OAuth discovery, aggregate tool routing, and Windows compatibility.

#### Features

- Support personal upstream OAuth bindings, with per-user authorization and dashboard connection controls. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1318
- Support personal credential slots in stdio arguments using explicit `{{args.API_KEY}}` placeholders. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1313

#### Fixes

- Publish path-aware OAuth protected-resource metadata and matching authentication challenges. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1322
- Preserve aggregate tool naming and routing for OpenAPI and personal upstreams in Apps-capable clients. by @zhiwei-dong in https://github.com/samanhappy/mcphub/pull/1320
- Fix MCPB uploads on Windows by keeping the rename destination absent. by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1314
- Fix Windows path matching in the Jest transform for `jose`. by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1315

#### 摘要

v1.1.4 扩展了上游服务的个人身份认证能力，支持独立的 OAuth 连接和 stdio 参数中的个人凭据槽位，同时改进 OAuth 服务发现、聚合工具路由和 Windows 兼容性。

#### 功能

- 支持个人上游 OAuth 绑定，提供逐用户独立授权和仪表盘连接管理。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1318
- 支持通过显式 `{{args.API_KEY}}` 占位符在 stdio 参数中使用个人凭据槽位。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1313

#### 修复

- 发布与端点路径对应的 OAuth 受保护资源元数据及匹配的认证质询。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1322
- 修复支持 Apps 的客户端中 OpenAPI 和个人上游的聚合工具命名与路由。by @zhiwei-dong in https://github.com/samanhappy/mcphub/pull/1320
- 确保重命名目标目录不存在，修复 Windows 上的 MCPB 上传失败。by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1314
- 修复 Jest 对 `jose` 的转换规则在 Windows 上的路径匹配。by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1315

#### New Contributors

- @zhiwei-dong made their first contribution in #1320
- @remote-controlled-man made their first contribution in #1315

#### References

- fix: publish path-aware OAuth protected resource metadata by @samanhappy in https://github.com/samanhappy/mcphub/pull/1322
- fix(apps): preserve aggregate routing for OpenAPI and personal upstreams by @zhiwei-dong in https://github.com/samanhappy/mcphub/pull/1320
- feat: support personal upstream OAuth bindings by @samanhappy in https://github.com/samanhappy/mcphub/pull/1318
- fix(test): match jose transform paths on Windows by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1315
- fix(mcpb): keep upload rename destination absent on Windows by @remote-controlled-man in https://github.com/samanhappy/mcphub/pull/1314
- feat: support personal credential slots in stdio args by @samanhappy in https://github.com/samanhappy/mcphub/pull/1313
- docs: add GitHub Sponsors button to READMEs by @samanhappy in https://github.com/samanhappy/mcphub/pull/1308
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.3...v1.1.4

---

### 1.1.3 (2026-10-11)

#### Summary

MCPHub v1.1.3 adds administrator-managed CIDR allowances for upstream access and improves compatibility for CLI tool calls, MCP Apps widgets on idle on-demand servers, and stateful tools in ChatGPT Work/Codex.

#### Features

- Allow administrators to configure IPv4/IPv6 CIDR ranges for upstream access through Settings or `systemConfig.network.allowedCidrs`. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1300

#### Fixes

- Initialize MCP sessions for CLI tool calls, fixing HTTP 400 errors caused by missing session IDs. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1304
- Wake idle on-demand servers when reading their `ui://` widgets, preventing premature “Resource not found” errors. by @jcollas in https://github.com/samanhappy/mcphub/pull/1303
- Support authenticated, scoped session-state correlation through OpenAI session metadata when the explicit state header is absent, restoring stateful tool compatibility in ChatGPT Work/Codex. by @khanhkit in https://github.com/samanhappy/mcphub/pull/1307

#### 摘要

MCPHub v1.1.3 新增由管理员配置的上游访问 CIDR 白名单，并改善 CLI 工具调用、空闲按需启动服务器的 MCP Apps 小组件，以及 ChatGPT Work/Codex 中有状态工具的兼容性。

#### 功能

- 支持管理员通过设置页面或 `systemConfig.network.allowedCidrs` 配置允许上游访问的 IPv4/IPv6 CIDR 网段。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1300

#### 修复

- CLI 工具调用前初始化 MCP 会话，修复因缺少会话 ID 导致的 HTTP 400 错误。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1304
- 读取 `ui://` 小组件时唤醒空闲的按需启动服务器，避免提前返回“Resource not found”错误。by @jcollas in https://github.com/samanhappy/mcphub/pull/1303
- 未提供显式状态请求头时，支持通过 OpenAI 会话元数据在已认证的作用域内关联会话状态，恢复 ChatGPT Work/Codex 中有状态工具的兼容性。by @khanhkit in https://github.com/samanhappy/mcphub/pull/1307

#### New Contributors

- @khanhkit made their first contribution in #1307

#### References

- fix: support OpenAI session state fallback by @khanhkit in https://github.com/samanhappy/mcphub/pull/1307
- docs: add AtomGit hosting link to READMEs by @samanhappy in https://github.com/samanhappy/mcphub/pull/1305
- fix: initialize MCP sessions for CLI tool calls by @samanhappy in https://github.com/samanhappy/mcphub/pull/1304
- fix(apps): wake an idle on-demand server to serve its ui:// widget by @jcollas in https://github.com/samanhappy/mcphub/pull/1303
- feat: allow admin-managed upstream CIDR ranges by @samanhappy in https://github.com/samanhappy/mcphub/pull/1300
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.2...v1.1.3

---

### 1.1.2-build.1 (2026-10-10)

CI 变更
- feat(addons): 为 6 个 addon 补充图标

---

### 1.1.2 (2026-10-10)

#### Summary

MCPHub v1.1.2 adds JWKS-based forward authentication and enables MCP Apps widgets for pinned tools on smart-routing group endpoints. It also improves upstream compatibility and server lifecycle reliability by correcting overly broad IP blocking, adding an administrator-controlled exception for HTTP OAuth token endpoints, preserving personal credentials during plain server renames, and preventing duplicate queued on-demand discovery.

#### Features

- Add JWKS-based forward authentication for dashboard APIs and MCP transports. by @yash025 in https://github.com/samanhappy/mcphub/pull/1295
- Preserve MCP Apps metadata on pinned tools at `$smart/{group}`, enabling widgets for compatible clients. by @jcollas in https://github.com/samanhappy/mcphub/pull/1296

#### Fixes

- Cancel queued on-demand discovery when tools are already cached or the runtime is no longer eligible, avoiding duplicate server processes. by @xujiantop-crypto in https://github.com/samanhappy/mcphub/pull/1297
- Correct the CGNAT blocklist range so public 100.x and 101.x addresses are no longer incorrectly blocked. by @OsamaAnsar in https://github.com/samanhappy/mcphub/pull/1294
- Allow administrators to explicitly enable HTTP OAuth token endpoints per upstream, with the exception disabled by default. by @samanhappy in https://github.com/samanhappy/mcphub/pull/1293
- Preserve personal credential bindings when renaming a server without changing its connection configuration. by @SelfRef in https://github.com/samanhappy/mcphub/pull/1291

#### 摘要

MCPHub v1.1.2 新增基于 JWKS 的转发认证，并支持在智能路由分组端点上为固定工具展示 MCP Apps 小组件。本版本还提升了上游兼容性和服务器生命周期的稳定性：修正范围过大的 IP 拦截，为 HTTP OAuth 令牌端点提供由管理员控制的例外设置，在仅重命名服务器时保留个人凭据，并避免排队的按需发现任务重复启动进程。

#### 功能

- 为仪表盘 API 和 MCP 传输新增基于 JWKS 的转发认证。by @yash025 in https://github.com/samanhappy/mcphub/pull/1295
- 保留 `$smart/{group}` 固定工具的 MCP Apps 元数据，让兼容客户端能够展示小组件。by @jcollas in https://github.com/samanhappy/mcphub/pull/1296

#### 修复

- 当工具已缓存或运行实例不再满足执行条件时，取消排队的按需发现任务，避免重复启动服务器进程。by @xujiantop-crypto in https://github.com/samanhappy/mcphub/pull/1297
- 修正 CGNAT 拦截范围，避免错误拦截公网 100.x 和 101.x 地址。by @OsamaAnsar in https://github.com/samanhappy/mcphub/pull/1294
- 允许管理员为单个上游显式启用 HTTP OAuth 令牌端点，该例外默认关闭。by @samanhappy in https://github.com/samanhappy/mcphub/pull/1293
- 在仅重命名服务器且未更改连接配置时，保留用户的个人凭据绑定。by @SelfRef in https://github.com/samanhappy/mcphub/pull/1291

#### New Contributors

- @xujiantop-crypto made their first contribution in #1297
- @yash025 made their first contribution in #1295
- @OsamaAnsar made their first contribution in #1294

#### References

- fix: cancel already primed queued on-demand discovery by @xujiantop-crypto in https://github.com/samanhappy/mcphub/pull/1297
- feat(smart-routing): keep MCP Apps metadata on pinned tools of $smart/{group} by @jcollas in https://github.com/samanhappy/mcphub/pull/1296
- feat(auth): add JWKS forward auth by @yash025 in https://github.com/samanhappy/mcphub/pull/1295
- fix(ssrf): correct the CGNAT range so public 100.x addresses are not blocked by @OsamaAnsar in https://github.com/samanhappy/mcphub/pull/1294
- fix(oauth): allow admin-controlled HTTP token endpoints per upstream by @samanhappy in https://github.com/samanhappy/mcphub/pull/1293
- fix(servers): keep personal credential bindings across a plain server rename by @SelfRef in https://github.com/samanhappy/mcphub/pull/1291
- Full changelog: https://github.com/samanhappy/mcphub/compare/v1.1.1...v1.1.2

<!-- auto-generated by CI -->
