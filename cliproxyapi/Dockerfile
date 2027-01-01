#=============================================================================
# CLIProxyAPI HA Addon - debian-base + 上游 release 二进制
#=============================================================================
# 上游: https://github.com/router-for-me/CLIProxyAPI (MIT)
# 管理面板: CPAMP v2（按 HA 选项 PANEL_MODE 切换）
#   - lite: 仅轻量单文件 management.html（嵌入 CPA :8317，HAProxy Ingress :8071）
#   - full: 额外启用 CPAMP v2 外接控制面（cpamp :18319 + cpamp-ingress :18317）
#   - 仅从 cpamp-native-v2 提取控制面二进制，丢弃包内捆绑的旧版 cli-proxy-api，
#     保证 CPA 核心始终独立快速跟随 router-for-me/CLIProxyAPI 最新版本
#=============================================================================

ARG BUILD_FROM=ghcr.io/hassio-addons/debian-base:9.3.0
FROM ${BUILD_FROM}

LABEL org.opencontainers.image.authors="solarflows"
LABEL org.opencontainers.image.source="https://github.com/solarflows/HomeAssistant-Addons"

ARG TARGETARCH

# 运行时依赖: curl(健康检查/下载), ca-certificates, haproxy(Ingress轻量反代)
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        curl \
        ca-certificates \
        haproxy \
    && rm -rf /var/lib/apt/lists/*

# ---- 层1: CPAMP 管理面板种子（仅 PANEL_VERSION 变更时重建此层）----
# 单文件 management.html，断网首启可用；运行时由 CPA 的
# panel-github-repository 机制自动更新。
ARG PANEL_VERSION
RUN test -n "${PANEL_VERSION}" || { echo "PANEL_VERSION is required"; exit 1; } \
    && mkdir -p /opt/cliproxyapi-seed \
    && PANEL_URL="https://github.com/cpamp-hq/cpamp/releases/download/v${PANEL_VERSION}/management.html" \
    && echo "Downloading CPAMP panel from: ${PANEL_URL}" \
    && ( \
        curl -fsSL -A "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" --connect-timeout 20 --max-time 180 --retry 5 --retry-delay 5 --retry-all-errors "${PANEL_URL}" -o /opt/cliproxyapi-seed/management.html \
        || curl -fsSL -A "Mozilla/5.0" --connect-timeout 20 --max-time 180 --retry 3 --retry-delay 5 "https://ghfast.top/${PANEL_URL}" -o /opt/cliproxyapi-seed/management.html \
        || curl -fsSL -A "Mozilla/5.0" --connect-timeout 20 --max-time 180 --retry 3 --retry-delay 5 "https://mirror.ghproxy.com/${PANEL_URL}" -o /opt/cliproxyapi-seed/management.html \
    ) \
    && test -s /opt/cliproxyapi-seed/management.html \
    && sed -i 's|ss=()=>{try{let{protocol:e,hostname:t,port:n}=window.location;return rs(`${e}//${t}${n?`:${n}`:``}`)}|ss=()=>{try{let{protocol:e,hostname:t,port:n,pathname:m}=window.location;let p=m.replace(/\\/management\\.html.*/i,``);return rs(`${e}//${t}${n?`:${n}`:``}${p}`)}|g' /opt/cliproxyapi-seed/management.html

# ---- 层1.5: CPAMP v2 控制面二进制（仅 PANEL_VERSION 变更时重建此层）----
# 从 cpamp-native-v2 完整原生包仅提取 cpamp + cpamp-ingress（不依赖内部热更槽位包 cpamp-slot），
# 显式丢弃包内捆绑的 cli-proxy-api，确保网关核心始终由层2独立快速更新。
RUN CPAMP_URL="https://github.com/cpamp-hq/cpamp/releases/download/v${PANEL_VERSION}/cpamp-native-v2_v${PANEL_VERSION}_linux_${TARGETARCH}.tar.gz" \
    && echo "Downloading CPAMP v2 control-plane binaries from: ${CPAMP_URL}" \
    && ( \
        curl -fsSL -A "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" --connect-timeout 20 --max-time 180 --retry 5 --retry-delay 5 --retry-all-errors "${CPAMP_URL}" -o /tmp/cpamp.tar.gz \
        || curl -fsSL -A "Mozilla/5.0" --connect-timeout 20 --max-time 180 --retry 3 --retry-delay 5 "https://ghfast.top/${CPAMP_URL}" -o /tmp/cpamp.tar.gz \
        || curl -fsSL -A "Mozilla/5.0" --connect-timeout 20 --max-time 180 --retry 3 --retry-delay 5 "https://mirror.ghproxy.com/${CPAMP_URL}" -o /tmp/cpamp.tar.gz \
    ) \
    && mkdir -p /tmp/cpamp \
    && tar -xzf /tmp/cpamp.tar.gz -C /tmp/cpamp --strip-components=1 \
    && mv /tmp/cpamp/bin/cpamp /usr/local/bin/cpamp \
    && mv /tmp/cpamp/bin/cpamp-ingress /usr/local/bin/cpamp-ingress \
    && chmod +x /usr/local/bin/cpamp /usr/local/bin/cpamp-ingress \
    && test -x /usr/local/bin/cpamp \
    && test -x /usr/local/bin/cpamp-ingress \
    && rm -rf /tmp/*

# ---- 层2: CPA 二进制（CPA_VERSION 变更频繁，放最后：上游发版仅重建此层及之后）----
# 默认 Linux 构建：支持动态插件，GLIBC 2.17 基线
ARG CPA_VERSION
RUN test -n "${CPA_VERSION}" || { echo "CPA_VERSION is required"; exit 1; } \
    && ARCH=$(case "${TARGETARCH}" in \
        amd64) echo "amd64" ;; \
        arm64) echo "aarch64" ;; \
        *) echo "${TARGETARCH}" ;; \
    esac) \
    && mkdir -p /CLIProxyAPI \
    && CPA_URL="https://github.com/router-for-me/CLIProxyAPI/releases/download/v${CPA_VERSION}/CLIProxyAPI_${CPA_VERSION}_linux_${ARCH}.tar.gz" \
    && echo "Downloading CLIProxyAPI from: ${CPA_URL}" \
    && ( \
        curl -fsSL -A "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" --connect-timeout 20 --max-time 180 --retry 5 --retry-delay 5 --retry-all-errors "${CPA_URL}" -o /tmp/cpa.tar.gz \
        || curl -fsSL -A "Mozilla/5.0" --connect-timeout 20 --max-time 180 --retry 3 --retry-delay 5 "https://ghfast.top/${CPA_URL}" -o /tmp/cpa.tar.gz \
        || curl -fsSL -A "Mozilla/5.0" --connect-timeout 20 --max-time 180 --retry 3 --retry-delay 5 "https://mirror.ghproxy.com/${CPA_URL}" -o /tmp/cpa.tar.gz \
    ) \
    && tar -xzf /tmp/cpa.tar.gz -C /CLIProxyAPI \
    && chmod +x /CLIProxyAPI/cli-proxy-api \
    && rm -rf /tmp/*

# 复制 HA rootfs (S6 overlay)
COPY rootfs /

# 修复 Windows 平台丢失的执行权限 (Git 不保留 Unix 权限位)
RUN chmod a+x /etc/cont-init.d/*.sh /etc/s6-overlay/s6-rc.d/*/run /etc/s6-overlay/s6-rc.d/*/finish

# WRITABLE_PATH: CPA 运行时可写目录统一基准（上游 util.WritablePath()）
#   → logs（启用 logging-to-file 时）、static 面板缓存、discovery 状态均落到 /data
ENV WRITABLE_PATH=/data/cliproxyapi
# 管理面板缓存目录（持久化到 /data，跨 addon 更新保留）
ENV MANAGEMENT_STATIC_PATH=/data/cliproxyapi/static

# 端口 (8317=原生API/轻量面板, 18317=CPAMP v2完整面板[PANEL_MODE=full], 8071=Ingress轻量反代)
EXPOSE 8317/tcp 18317/tcp 8071/tcp

# Healthcheck（默认检查 CPA /healthz；PANEL_MODE=full 时串联检查 CPAMP /health）
HEALTHCHECK --interval=30s --start-period=45s --timeout=5s --retries=3 \
    CMD curl -sfo /dev/null --noproxy '*' --max-time 5 "http://127.0.0.1:8317/healthz" \
        && { [ ! -f /run/cpamp/enabled ] || curl -sfo /dev/null --noproxy '*' --max-time 5 "http://127.0.0.1:18317/health"; } \
        || exit 1

# S6 overlay 接管启动
# 启动脚本见 rootfs/etc/s6-overlay/s6-rc.d/cliproxyapi/run