# syntax=docker/dockerfile:1
# ==============================================================================
# WorkBuddy2API Hub HA Addon - Alpine 多阶段源码构建 (S6 overlay)
# Stage 1: 拉取上游源码并应用统一补丁，静态编译 Go uTLS ClientHello 桥与 Go 网关
# Stage 2: ghcr.io/hassio-addons/base:21.1.1 运行时 + S6 进程监督与热更新协同
# ==============================================================================

ARG BUILD_FROM=ghcr.io/hassio-addons/base:21.1.1

# ==============================================================================
# [Stage 1/2] Source Fetch, Hot Patching & Cross-compile (构建阶段)
# ==============================================================================
FROM --platform=$BUILDPLATFORM golang:1.24 AS builder

ARG TARGETOS
ARG TARGETARCH
ARG WB2API_VERSION
RUN test -n "${WB2API_VERSION}" || { echo "WB2API_VERSION is required"; exit 1; }

# --- 1.1 Source Fetch ---
RUN git clone --depth 1 --branch "v${WB2API_VERSION}" \
        https://github.com/niyouqianma/workbuddy2api-hub.git /src/workbuddy2api-hub \
    || { echo "Failed to clone workbuddy2api-hub @ v${WB2API_VERSION}"; exit 1; }

WORKDIR /src/workbuddy2api-hub

# --- 1.2 Apply Hot Patches ---
RUN --mount=type=bind,from=common,source=apply-patches.sh,target=/tmp/apply-patches.sh \
    --mount=type=bind,source=patches,target=/patches \
    sh /tmp/apply-patches.sh

# --- 1.3 Compile Go Binaries & Assemble Runtime Layout ---
ENV GOPROXY="https://proxy.golang.org,https://goproxy.io,direct"
RUN mkdir -p /opt/app/bin /opt/app/licenses/wb-tls-bridge \
    && cd /src/workbuddy2api-hub/tools/wb-tls-bridge \
    && CGO_ENABLED=0 GOOS=${TARGETOS} GOARCH=${TARGETARCH} \
       go build -trimpath -ldflags="-s -w" -o /opt/app/bin/wb-tls-bridge . \
    && cp /src/workbuddy2api-hub/tools/wb-tls-bridge/README.md /opt/app/licenses/wb-tls-bridge/README.md \
    && cp -r /src/workbuddy2api-hub/tools/wb-tls-bridge/licenses/. /opt/app/licenses/wb-tls-bridge/ \
    && if [ -d /src/workbuddy2api-hub/gateway ]; then \
           cd /src/workbuddy2api-hub/gateway \
           && CGO_ENABLED=0 GOOS=${TARGETOS} GOARCH=${TARGETARCH} \
              go build -trimpath -ldflags="-s -w" -o /opt/app/bin/wb-gateway ./cmd/wb-gateway; \
       fi \
    && if [ -d /src/workbuddy2api-hub/backend ]; then \
           cp /src/workbuddy2api-hub/backend/*.py /opt/app/; \
           if [ -d /src/workbuddy2api-hub/backend/wb_webgateway ]; then \
               cp -r /src/workbuddy2api-hub/backend/wb_webgateway /opt/app/wb_webgateway; \
           fi; \
       else \
           cp /src/workbuddy2api-hub/*.py /opt/app/; \
           if [ -d /src/workbuddy2api-hub/wb_webgateway ]; then \
               cp -r /src/workbuddy2api-hub/wb_webgateway /opt/app/wb_webgateway; \
           fi; \
       fi \
    && if [ -f /src/workbuddy2api-hub/frontend/dashboard.html ]; then \
           cp /src/workbuddy2api-hub/frontend/dashboard.html /opt/app/; \
           if [ -d /src/workbuddy2api-hub/frontend/web ]; then \
               cp -r /src/workbuddy2api-hub/frontend/web /opt/app/web; \
           fi; \
       else \
           cp /src/workbuddy2api-hub/dashboard.html /opt/app/; \
           if [ -d /src/workbuddy2api-hub/web ]; then \
               cp -r /src/workbuddy2api-hub/web /opt/app/web; \
           fi; \
       fi \
    && for f in /src/workbuddy2api-hub/*.sh; do if [ -f "$f" ]; then cp "$f" /opt/app/; fi; done

# ==============================================================================
# [Stage 2/2] Runtime Environment (生产运行环境)
# ==============================================================================
FROM ${BUILD_FROM}

LABEL org.opencontainers.image.authors="solarflows"
LABEL org.opencontainers.image.source="https://github.com/solarflows/HomeAssistant-Addons"

# --- 2.1 Runtime Dependencies ---
# python3 / py3-yaml: 网关主程序及可选 Mihomo 订阅桥依赖
# jq / curl / tzdata / ca-certificates / procps: 选项回填、探针、时区与进程管理
RUN apk add --no-cache \
        python3 \
        py3-yaml \
        jq \
        curl \
        tzdata \
        ca-certificates \
        procps

# --- 2.2 Application Artifacts ---
COPY --from=builder /opt/app /app
RUN mkdir -p /app/accounts /app/usage /app/subbridge-data \
    && find /app -maxdepth 1 -name '*.sh' -exec chmod +x {} + \
    && chmod +x /app/bin/*

# --- 2.3 HA Rootfs & Permissions ---
COPY rootfs /
RUN chmod a+x /etc/cont-init.d/*.sh /etc/s6-overlay/s6-rc.d/*/run /etc/s6-overlay/s6-rc.d/*/finish

# --- 2.4 Network & Healthcheck ---
ENV PYTHONUNBUFFERED=1 \
    HOST=0.0.0.0 \
    PORT=8788

WORKDIR /app
EXPOSE 8788/tcp

HEALTHCHECK --interval=30s --start-period=60s --timeout=5s --retries=3 \
    CMD curl -sfo /dev/null --noproxy '*' --max-time 5 "http://127.0.0.1:${PORT}/health" || exit 1
