### 2.1.0.1 (2027-01-02)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 2.1.0 (2026-12-30)

#### Highlights

TRAWL v2.1.0 adds session controls, smaller native API responses and new browser handlers.

- Move the pointer in kept-page sessions with the new hover and mouse operations. SDK 1.1.0 exposes both methods.
- Return HTML without a duplicate byte representation. Keep the existing binary default, or request raw bytes or base64 explicitly.
- Keep Tier 2 cookies scoped to the final page URL and mark MCP page content as untrusted data.
- Add optional WAV and FLAC conversion for custom speech-to-text services.
- Download the managed browser add-on from its official upstream release while keeping the existing version and integrity pin (#376).
- Run development, CI and container workloads on Bun 1.5.0.
- Include upstream security fixes in node-forge, Hono and the desktop zbus dependencies. Remove the obsolete domutils 3 dependency and update the WAF classifier build to Go 1.27.5 and x/net 0.64.0.

#### Major changes

- cd5b50c: use the official uBlock Origin release asset for managed browser setup, avoiding the Mozilla download failure reported in #376.
- 4becd89: add opt-in HTTP replay for proxy-bound sessions and FlareSolverr-compatible POST requests (#365).
- 80f0127: keep unrelated sites' cookies out of Tier 2 responses (#375).
- 1091239: add MCP trust markers and client guidance while preserving page content (#373).
- 5f8a260: remove duplicate HTML response bodies and add the `responseBody` option (#357).
- a6bc711: add hover and mouse operations to browser sessions and the SDK (#331).
- 5143189: add optional audio format conversion with bounded processing and cancellation (#359).
- 403ef4c: retain ordinary HTTP handling for content pages that load a sitewide reCAPTCHA script (#366).
- 0d9364f, f4d1031: improve browser challenge handling and page-close error reporting (#343, #342).
- f51d5db, 0c16693, 86a08f8, 3bef4ed, fbd38c0: add browser handlers and related resource cleanup (#335, #336, #337, #369, #360).
- a042a8f: align development, CI and container toolchains on Bun 1.5.0 (#361).
- d71df2f: document Valkey and KiviDB session-cache compatibility (#372).

#### Compatibility

- By default, `body` is omitted when `html` is non-empty. Read `html` for page content, or set `responseBody: "raw"` to keep the previous format. Default binary and FlareSolverr responses are unchanged.
- SDK users need version 1.1.0 or newer for `responseBody: "base64"`. SDK 1.0.0 remains compatible with default responses.

**Full changelog:** https://github.com/germondai/trawl/compare/v2.0.1...v2.1.0

---

### 2.0.1 (2026-12-16)

#### Highlights

TRAWL v2.0.1 improves browser startup error handling and fixes proxy URL and response encoding compatibility.

- Give bundled browser cache preparation its own bounded wait before starting the browser launch timer.
- Accept `socks5h://` proxy URLs for configured pools, per-request overrides and browser sessions while keeping DNS resolution at the proxy.
- Add opt-in `MITM_PRESERVE_CHARSET` for clients that require legacy HTML encodings. Preserve the declared single-byte charset only when conversion is lossless; otherwise return UTF-8.

- Include upstream JSON parsing security fixes in the native application and mobile runtime.

#### Major changes

- f9ee57f: apply content-process limits to the temporary GPU probe, retry an initial browser launch once after confirmed cleanup, and include CPU and memory limits in timeout errors (#344).
- 16d61dc: normalize SOCKS5 hostname proxy URLs across entry points (#345).
- e10593b: preserve legacy response charsets only when the rendered HTML can be encoded without loss (#346).
- 2fe3567: separate cache preparation from the launch deadline, report preparation failures separately and prevent late launches after a timeout or shutdown (#348).
- b5fcce2: require `serde_json` 1.0.157 or newer for the native application and mobile runtime, including RUSTSEC-2026-0649, RUSTSEC-2026-0650 and RUSTSEC-2026-0659 (#352).

The slow-start report on Intel Celeron N4020 (#339) remains open. These startup fixes have not been verified on that hardware.

**Full changelog:** https://github.com/germondai/trawl/compare/v2.0.0...v2.0.1

---

### 2.0.0 (2026-12-08)

#### Highlights

**TRAWL v2 brings native apps for macOS, Windows, Linux and Android.** Send requests, inspect responses, review history and manage instances from one workspace. Desktop can manage a local Camoufox engine or connect to a remote server; Android provides its own HTTP/System WebView runtime.

- **Request workspace:** request tabs, headers and bodies, response views, request history, browser sessions and diagnostics.
- **App controls:** six interface languages, System/Light/Dark appearance, interface zoom, editable desktop shortcuts, command palette, tray controls and navigation gestures.
- **Managed browsers:** select supported Camoufox builds, download in the background, repair installations and control activation from a shared verified catalog.
- **CLI and SDK 1.0.0:** named server profiles and native runtime management in `@trawltools/cli`; typed requests, session actions, detailed errors and streaming subscriptions in `@trawltools/client`.
- **Instance controls:** searchable settings, resource profiles, request diagnostics, bounded captures and instance-scoped DNS configuration.

### Native apps

**macOS: Request activity**

![TRAWL macOS app showing request activity with demo data](https://raw.githubusercontent.com/germondai/trawl/154a09c99c00a305fb7cd628188980566d19ca86/apps/web/public/screenshots/macos-overview.webp)

<details>
<summary>Windows, Linux and Android screenshots</summary>

**Windows: Request workbench**

![TRAWL Windows app showing the request editor and response status](https://raw.githubusercontent.com/germondai/trawl/154a09c99c00a305fb7cd628188980566d19ca86/apps/web/public/screenshots/windows-workbench.webp)

**Linux: Local instance overview**

![TRAWL Linux app showing local instance activity with demo data](https://raw.githubusercontent.com/germondai/trawl/154a09c99c00a305fb7cd628188980566d19ca86/apps/web/public/screenshots/linux-overview.webp)

**Android: Response inspection**

<img src="https://raw.githubusercontent.com/germondai/trawl/154a09c99c00a305fb7cd628188980566d19ca86/apps/web/public/screenshots/android-response.webp" alt="TRAWL Android app showing a JSON response" width="270">

</details>

Screenshots use demo data from the app gallery.

#### Major changes

- 53da2a8, 8b6b8e6: introduce the native application platform and headless runtime distributions while retaining the Docker deployment workflow.
- 324597b: complete SDK session methods, validate response metadata and bound cancellation, response handling and stream cleanup; add a runnable SDK walkthrough.
- 9d22b0d: distinguish upstream proxy authentication challenges, rejected credentials and subsequent navigation failures (#324).
- cfe5bee, 154a09c: support private Android release signing profiles and preserve Windows installer identity for upgrades from earlier desktop builds.
- d619db8: refresh compatible desktop dependencies and Vue tooling. PR checks follow affected workspaces; release verification retains the full gate.

Android's local runtime exposes a documented subset of desktop capabilities. A remote connection uses the capabilities of its selected server.

App updates use signed packages. Android APKs use the persistent release signing identity. macOS packages use ad-hoc signing without Developer ID/notarization; Windows packages do not have an Authenticode certificate. Follow the platform installation instructions when a system publisher warning appears.

The native application ID is `com.trawltools.trawl`. Android previews using a different application ID install separately. Back up existing configuration and retained data before upgrading.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.13.0...v2.0.0

---

### 1.13.0 (2026-12-04)

#### Highlights

- **Updated browser:** official Camoufox 159.0-beta.43 with bundled uBlock Origin. The reporter confirmed that this resolves the product-page rejection in #317.
- **Optional hCaptcha vision:** image challenges can use your OpenAI-compatible vision endpoint. Checkbox and audio handling remain available without one.
- **More reliable requests:** preserve MITM redirects, prevent repeated writes, reuse sessions after waiting for a browser and release cancelled native response reads promptly.

#### Major changes

- 6115a59, fed0936: migrate to the official Camoufox launcher and retain its bundled uBlock Origin (#319, #320).
- b135116: add optional hCaptcha vision handling with bounded screenshots, cancellation and rendered-image checks (#318).
- 5c76eb3, b2bb048: preserve proxy redirect semantics, prevent write replay and recheck sessions after browser acquisition (#314, #316).
- 2ed8f50, 4946f52: accept dotted session IDs, reject false successes, distinguish origin failures and stop stale DataDome answers (#312, #313).
- bb1c0cb: refresh compatible dependencies and build images, including node-wreq 3.2.2, Nuxt 4.7.1, Node.js 26.14.0, Rust 1.100.1, Redis 8.12.0 and Nginx 1.31.10.

No configuration or data migration is required. Recreate the container and retain existing Redis data, dashboard volumes and MITM CA files. Vision is opt-in through `VISION_URL` and `VISION_MODEL`; screenshots are sent to that configured endpoint. The client remains at 0.1.0 and is not published to npm by this release.

Thanks to @opastorello for hCaptcha vision, @DuLerWeil for the proxy work, and @Tip-Tutaki (#310), @MrRobotoGit (#315) and @Deterrence89 (#317) for the reports and verification.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.12.0...v1.13.0

---

### 1.12.0 (2026-11-23)

#### Highlights

- **More supported challenges:** AWS WAF audio, Baxia NC sliders and DataDome audio, with bounded retries and clearance checks. The DataDome slider remains experimental and opt-in.
- **Clearer CAPTCHA metrics:** per-solver attempts, solved, failed and success rate in the dashboard, plus CAPTCHA results on recent activity and failures.
- **More reliable proxy and sessions:** sessionless `/v1` requests honor the configured proxy pool, repeated proxy requests reuse their browser session, Redis reconnects automatically, and disconnected proxy clients cancel scrape work.

#### Major changes

- 47c14b7: add AWS WAF audio CAPTCHA handling (#283).
- ad66a79, f21d460: add Baxia NC support and handle access walls in default requests (#285, #305).
- 3b9f013: add DataDome audio handling and language-aware transcription (#291).
- 120aed2: show CAPTCHA results per solver in the dashboard (#286).
- 077659e, 25c480f, 99150c6: preserve proxy routing, isolate MITM listener state and cancel disconnected scrapes (#295, #299, #306, #307).
- 93ea0db, a4a3eee, 08d2a2c: restore Redis connectivity, reuse explicit-proxy sessions and flush MITM downloads before closing (#293, #296, #298, #300, #301, #304).
- e5e39a7, f456126: include page content in structured MCP results and expose session-cache health and metrics (#294, #297, #302, #303).
- 38e4b21, c0cfe6a: allow an explicit GeoIP address at startup and increase the default browser acquisition wait (#288, #289, #290).
- 891c915: update compatible dependencies, apply node-forge/Nginx security patches and prepare release metadata.

No data migration is required. Recreate the container and retain existing data volumes. Sessionless `/v1` requests now use `PROXY_URL` when configured; unavailable proxies do not fall back to direct traffic. The default browser acquisition wait increases from 15 to 30 seconds. The client remains at 0.1.0 and is not published to npm by this release.

With the optional `wreq` transport, cancelling a stalled body read can leave its connection open until the request timeout. The separate upstream fix is not included; Bun remains the default transport.

Thanks to @opastorello for the solvers, CAPTCHA dashboard and build/test improvements, and to @pbranly (#288), @thirstyraven (#293), @dolaresko (#294), @Hani-K (#295) and @hammamboumou (#296, #297, #298) for the reports and suggestions.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.11.1...v1.12.0

---

### 1.11.1-build.5 (2026-11-18)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.11.1-build.4 (2026-11-17)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.11.1-build.3 (2026-11-16)

Dockerfile 维护
- feat(healthcheck,skills): 全量标准化 Healthcheck 规约体系与智能体部署时序推导引擎
- fix(addons): resolve upstream runtime parameter discrepancies and configuration faults

---

### 1.11.1-build.2 (2026-11-15)

rootfs 维护
- refactor(addons): complete repository-wide config streamlining, zero-option TZ, and entrypoint timezone fallback

---

### 1.11.1-build.1 (2026-11-13)

CI 工作流维护
- docs: unify README layout and align real configs across all addons

---

### 1.11.1 (2026-11-12)

#### Highlights

- **More supported challenges:** supported ALTCHA and Friendly Captcha v1 access forms can complete over HTTP. Supported smallest-color Shumei puzzles are solved through the existing browser widget and verified through its accepted state.
- **More accurate detection:** ordinary page text and inert examples no longer trigger false Cloudflare/Turnstile detections. WAF metadata includes matched rules, incomplete evaluations and diagnostic codes.
- **More reliable proxy and sessions:** prevent unsafe request replay after ambiguous failures, preserve HTTP credentials, fix CONNECT/HEAD handling and close upstream work on disconnect. Implicit `/v1` session creation now counts toward the request deadline.

#### Major changes

- 32daf1b: add bounded HTTP PoW handling for supported ALTCHA and Friendly Captcha v1 access forms (#279).
- 3446c99: solve supported Shumei spatial puzzles in the active browser widget (#280).
- 9e71e88: expose detailed WAF detection metadata (#258, #277).
- f8a88de: avoid false Cloudflare/Turnstile detections (#278).
- acf7956: fix proxy lifecycle, response handling, session deadlines, metrics, MHTML accounting and web headers (#281).
- ee916aa: refresh compatible patch dependencies and prepare release metadata.

No configuration or data migration is required. Recreate the container and retain existing data volumes. Proxy `Authorization` is supported by HTTP tiers; use cookies for authenticated requests requiring browser solving. The client remains at 0.1.0 and is not published to npm by this release.

Thanks to @opastorello for the ALTCHA/Friendly Captcha and Shumei contributions.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.11.0...v1.11.1

---

### 1.11.0 (2026-11-09)

#### Highlights

- **Native HTTP proof of work:** supported NCBI and Anubis GET challenges can complete before browser escalation. Hashing runs in a cancellable worker with one search thread and a one-second budget within the request deadline; unsupported or rejected attempts keep browser fallback.
- **Opt-in POST clearance reuse:** set `httpReplay: true` to reuse browser-verified Cloudflare or Anubis clearance over HTTP. Accepted or ambiguous POST submissions are not resent during recovery.
- **Prowlarr proxy pings fixed:** successful pings no longer require cookies when `FLARESOLVERR_COOKIE_FALLBACK=true`; protected indexers retain the cookie handoff checks.

#### Major changes

- 8080501: add bounded native NCBI/Anubis proof-of-work solving, cookie scoping and protocol checks (#272).
- a3052c3: add safe, opt-in HTTP clearance replay for POST requests (#268, #274).
- a921f12: preserve cookie-free Prowlarr ping checks (#273, #275).
- cde7abc: refresh compatible workspace and cryptographic dependencies; build native PoW with Rust 1.99.1 and retain the validated browser/runtime combination.

No configuration or data migration is required. Recreate the container with the updated image and keep existing data volumes. The client workspace remains at 0.1.0; this release does not publish it to npm.

Thanks to @yuxi-liu-wired for the native PoW contribution, @TheBeastLT for POST clearance replay and @Feredzhanov for the Prowlarr ping report.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.10.1...v1.11.0

---

### 1.10.1-build.2 (2026-11-09)

CI 工作流维护
- chore(changelog): 全面规范全插件更新日志格式并为 Release 流水线注入语法自愈沙盒 [skip-rebuild]

---

### 1.10.1-build.1 (2026-11-08)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.10.1 (2026-11-06)

#### Highlights

- **Non-root Docker startup fixed:** standard and baseline images no longer retain build-time browser caches that prevented startup under another UID.
- **Charset-aware HTML:** the HTTP tier respects declared encodings, including Windows-1251.
- **Optional Prowlarr cookie handoff:** set `FLARESOLVERR_COOKIE_FALLBACK=true` to try one browser tier when a successful stateless `/v1` GET returns no usable cookies. It remains off by default and respects the original request deadline.
- **GeoIP build validation:** accept current snapshots and check the bundled database with its MaxMind reader.

#### Major changes

- 25032bc: isolate build-time browser caches and test readiness as UID 1000 (#265, #269).
- 0dd8e40: validate bundled GeoIP snapshots (#269).
- e9a6144: decode HTTP-tier HTML using the declared charset (#266).
- f907a6a: add opt-in FlareSolverr cookie fallback (#267, #270).
- 22fdc83: refresh Elysia 1.4.31, node-forge 1.4.3, Turndown 7.2.5, Biome 2.6.6 and tsdown 0.23.7; retain the validated browser/runtime pairing.

No configuration changes are required. Recreate the container with the updated image and keep existing data volumes. The client workspace remains at 0.1.0; this release does not publish it to npm.

Thanks to @TheBeastLT for the charset fix, @poulpor for the non-root startup report and @Feredzhanov for the cookie-handoff report.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.10.0...v1.10.1

---

### 1.10.0 (2026-11-04)

#### Highlights

- **Safer MCP connections:** validate and pin public destination IPs for HTTP and browser traffic, including upstream proxies. Isolate MCP clearance caching and require public-only named sessions.
- **Browser certificate revocations:** import bundled OneCRL data at startup and include the six eMudhra intermediate revocations in standard and baseline images.
- **Offline WAF diagnostics:** identify providers through wafmeow by default and expose metadata in results, logs, metrics and the dashboard. Solver routing is unchanged.
- **Optional cold boot:** launch browsers on demand and combine it with idle retirement for occasional use. Warm startup remains the default.
- **Native content endpoints:** use `/read` and `/extract` directly over HTTP. The typed client workspace supports Node.js, Bun, Deno and browsers; npm publication remains a separate step.

#### Major changes

- 17cdb33: pin MCP connections, separate clearance caching and restrict named sessions (#263).
- 587a590: backport browser certificate revocations and verify their effective state during image builds (#263).
- ab8a987, 7e49f24: add offline provider detection and diagnostic metrics (#258, #262).
- 0003c35, 5d17167: add opt-in browser cold boot and coordinate pool startup (#256, #257).
- 994394f, 0e9096c: expose native content endpoints and add the portable client workspace (#260).
- 8d99f36: preserve browser fallback when HTTP response headers stall (#259, #261).
- 2b87ee6: distinguish generated MITM failures from origin page responses (#254, #255).
- cb902ca: refresh compatible dependencies, including node-forge 1.4.2, Nuxt 4.6.4, LinkeDOM, web modules and client tooling. Align web/docs builds and CI on Node.js 26.13.0, build the WAF worker with Go 1.27.3, and update Redis to 8.10.3. Keep the compatible Camoufox/Playwright and uBlock Origin versions.

**MCP upgrade:** recreate sessions used by MCP with `publicOnly: true`. MCP now uses its own clearance cache. Upstream HTTP(S) proxies must support literal-IP CONNECT, including to port 80; TRAWL's intercepting MITM listener cannot serve as their upstream. See the [migration guide](https://github.com/germondai/trawl/blob/v1.10.0/apps/docs/deployment/configuration-migration.md#upgrading-from-v193-to-v1100). Native API, `/v1` and ordinary MITM access retain their trusted-operator behavior.

Thanks to @StLyn4 for cold boot, @IkariDevGIT for suggesting wafmeow, @Leardian for the security report, and @Project516 for the report and certificate-revocation backport.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.9.3...v1.10.0

---

### 1.9.3-build.3 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.9.3-build.2 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.9.3-build.1 (2026-11-03)

CI 工作流维护
- 自动化构建流水线与容器发布底座例行维护

---

### 1.9.3 (2026-10-24)

#### Highlights

- **Readable UTF-8 fragments:** preserve charset-less HTML across the native API, FlareSolverr API, MCP and proxy, while keeping JavaScript-rendered content and solved challenges intact.
- **Safer Cloudflare interaction:** stop pending click and keyboard fallbacks after an interstitial clears.
- **Patched runtimes:** Bun 1.4.4 and Node.js build tooling 26.12.1 include the upstream Brotli security fixes.
- Compatible dependency updates, Nginx 1.31.8 for web/docs, and the TRAWL logo favicon.

#### Major changes

- c10eaab preserves UTF-8 fragments without replacing rendered results with stale source (#251, #252).
- 80a6f72 retains adjacent fragment text in MCP outputs; 675c393 stops delayed Cloudflare clicks after clearance.
- 8ec4e7d updates Bun to 1.4.4; 94aa3a4 updates Node.js build tooling to 26.12.1.
- 0098977 updates web/docs favicons. 5fa105f refreshes compatible workspace and transitive dependencies, Docker images and versioned examples.

Thanks to @everpcpc and @Project516 for their contributions.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.9.2...v1.9.3

---

### 1.9.2 (2026-10-20)

#### Highlights

- **Prometheus metrics:** monitor main browser pool utilization, waiting requests and checkout counters through `GET /metrics`.
- **Opt-in graceful shutdown:** let accepted HTTP requests finish before sessions and browsers close. The default remains immediate shutdown.
- **Short document support:** use `allowShortContent` in native scraping for browser documents under 100 characters, while retaining challenge and network-error checks.
- **MHTML compatibility:** export folded archive headers that work with readers expecting Blink-style boundaries.

#### Major changes

- bf0b439 fixes MHTML Content-Type header folding (#243).
- 1aa41ed adds `allowShortContent`; c38f449 retains rejection of short error pages (#246, #247).
- 5a9d9bf adds Prometheus pool metrics; cea549c excludes failed checkout waits and 81d8237 exports cumulative wait in seconds (#244, #248).
- 75790ef adds shutdown draining; c4af8ba coordinates HTTP, named sessions and browser signal handling within one drain window (#245, #249).
- b4d96b4 forwards the drain setting in all Compose variants; 6707315 refreshes compatible build dependencies and prepares v1.9.2.

Thanks to @emandel2630 for the contributions.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.9.1...v1.9.2

---

### 1.9.1 (2026-10-19)

No changelog available.

---

### 1.9.0 (2026-10-19)

#### Highlights

- **Faster repeat requests:** reuse browser-verified Cloudflare and Anubis clearance over HTTP without another browser navigation. Every request still fetches fresh content, with browser fallback when clearance is rejected.
- **Less unnecessary browser work:** reduce repeated challenge checks, overlap supported widget verification with page settling, and improve Cloudflare, Turnstile, GeeTest and Anubis flows.
- **More reliable page delivery:** preserve delayed JavaScript content, avoid passive reCAPTCHA v3 false positives, and keep cached sessions bound to their proxy.
- **More control:** configure the default scrape deadline, choose whether to solve embedded widgets, or opt into Firefox TLS/HTTP2 impersonation while keeping Bun fetch as the default.
- **Refreshed release stack:** compatible dependency updates, updated standard and baseline images, and clearer deployment and performance documentation.

#### Major changes

- fc1aa5f and e11ad5a add automatic Cloudflare and Anubis HTTP clearance reuse. 03eb092 extends replay to other direct sessions only for a verified URL and matching document content, and avoids repeated HTTP attempts for known JavaScript shells (#222, #229).
- 68b1701, 6d02547 and ba420c7 reduce unnecessary challenge waits, overlap widget verification with page settling and streamline GeeTest drags. f1f34bc preserves delayed JavaScript content (#222).
- e100e2d and 8519904 separate page delivery from optional embedded CAPTCHA completion. FlareSolverr-compatible /v1 requests prioritize page content; native and MCP scraping expose solveEmbeddedCaptchas (#222).
- 7c93b84 and 9c9ecb2 bound Cloudflare recovery and retain time for residential fallback. db12f68 recognizes Turnstile tokens consumed during widget removal (#219, #221).
- a2023ea preserves proxy identity in cached sessions, 5996492 honors client Accept-Encoding, and 679b66b fixes MITM certificate serial encoding (#212, #218, #217).
- 868ffc6 captures supported Cloudflare Challenge Page parameters for the optional 2Captcha fallback without a site profile. Paid-provider acceptance remains unverified (#220).
- d5a426c adds SCRAPE_MAX_TIMEOUT_MS across scraping entry points. ed08d4f adds opt-in TIER1_TRANSPORT=wreq; Bun fetch remains the default (#214, #217, #231).

d63a6ea updates Bun to 1.4.3, camoufox-js to 0.13.0 and Nuxt to 4.6.2. Node.js is used for web/docs builds; the scraper service remains on Bun. Existing benchmark reports retain their original measurement date and build provenance.

Thanks to @HenrINC and @DuLerWeil for their contributions.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.8.0...v1.9.0

---

### 1.8.0-build.1 (2026-10-10)

CI 变更
- feat(addons): 为 6 个 addon 补充图标

---

### 1.8.0 (2026-10-10)

#### Highlights

- **Browser sessions:** keep cookies, localStorage and sessionStorage across requests, with shared session support for the native API, MCP and FlareSolverr-compatible clients.
- **Better resource management:** bounded request deadlines, cancellation cleanup, browser crash recovery and memory-aware recycling. Optional controls let smaller deployments disable ad blocking, adjust advertised browser concurrency or retire idle browsers.
- **More challenge support:** native Anubis and CAP handling, improvements to Cloudflare and other CAPTCHA flows, and an optional 2Captcha fallback.
- **Faster browser flows:** avoid unnecessary network-idle waits when a content selector is provided, while preserving default JavaScript settling.
- **Updated release stack:** refresh compatible dependencies and build web/docs images from the monorepo lockfile.

#### Major changes

- ca4bb00 and 4cabc71 add isolated browser sessions and FlareSolverr session compatibility (#188, #207).
- efda2f0 improves resource cleanup, deadlines, browser recovery and challenge solvers; 35d99ba moves dashboard history aggregation into SQLite (#191, #205).
- 4de58d5 improves Anubis detection and bounded browser recovery (#189, #197). a156b9c verifies every visible CAP widget.
- 33aabee adds optional 2Captcha fallback and site-specific task profiles (#27, #206). Real paid-service acceptance remains unverified.
- b04ea4d shares browser execution and preserves content readiness; db33272 bounds shutdown after unexpected process errors (#209).
- 7a86a7d adds opt-in meta refresh following; fbdf69c preserves raw text responses; 22a8475 validates custom Firefox preferences (#192, #201, #203).
- 8e8bebb updates compatible dependencies, 57e0d9d fixes web/docs Docker builds, and 2f1b8b6 prepares v1.8.0 (#210).

Thanks to @StLyn4, @elazar and @yuxi-liu-wired for their contributions.

**Full changelog:** https://github.com/germondai/trawl/compare/v1.7.0...v1.8.0

<!-- auto-generated by CI -->
