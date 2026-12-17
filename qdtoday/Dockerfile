# syntax=docker/dockerfile:1
# ==============================================================================
# QD-Today HA Addon - Alpine 同源多阶段构建 (全量版: 包含 OCR 套件)
# 编译与运行时均基于 hassio-addons/base:21.1.1 (Alpine 3.24 musl)，
# 挂载上游 3 个 musllinux wheelhouse 预编译轮子库，Stage 2 仅保留纯净运行时。
# ==============================================================================

ARG BUILD_FROM=ghcr.io/hassio-addons/base:21.1.1

FROM a76yyyy/onnxruntime:1.24.4-wheelhouse AS wh-onnx
FROM a76yyyy/ddddocr:1.6.1-wheelhouse AS wh-ddddocr
FROM a76yyyy/pycurl:2.0.6-wheelhouse AS wh-pycurl

# ==============================================================================
# [Stage 1/2] Build & Dependencies Compilation (同源构建阶段)
# ==============================================================================
FROM ${BUILD_FROM} AS builder

# --- 1.1 Toolchain & Package Manager ---
RUN apk add --no-cache \
        python3 py3-pip python3-dev \
        build-base linux-headers libffi-dev \
        git curl ca-certificates uv

# --- 1.2 Upstream Source Fetch ---
ARG QD_VERSION
RUN test -n "${QD_VERSION}" || { echo "QD_VERSION is required"; exit 1; }
RUN git clone --depth 1 --branch "${QD_VERSION}" https://github.com/qd-today/qd.git /src/qd \
    || { echo "Failed to clone qd-today @ ${QD_VERSION}"; exit 1; }

WORKDIR /src/qd

# --- 1.3 Apply Hot Patches ---
RUN --mount=type=bind,from=common,source=apply-patches.sh,target=/tmp/apply-patches.sh \
    --mount=type=bind,source=patches,target=/patches \
    sh /tmp/apply-patches.sh

# --- 1.4 Dependencies Installation via Wheelhouses ---
# 挂载上游 musllinux wheelhouse 索引，避免 ARM64 漫长的 C++ 源码编译，同时保持同源对齐
RUN --mount=type=bind,from=wh-onnx,source=/wheels,target=/w1 \
    --mount=type=bind,from=wh-ddddocr,source=/wheels,target=/w2 \
    --mount=type=bind,from=wh-pycurl,source=/wheels,target=/w3 \
    cat /w1/system-packages.txt /w2/system-packages.txt /w3/system-packages.txt | sort -u > /tmp/sys_pkgs.txt \
    && uv export --frozen --no-hashes --no-emit-project --extra ocr -o /tmp/requirements.txt \
    && python3 -c 'import glob, os, re, pathlib; wh = sorted(glob.glob("/w2/**/opencv_python_headless-*.whl", recursive=True)); p = pathlib.Path("/tmp/requirements.txt"); ver = os.path.basename(wh[0]).split("-")[1] if wh else ""; p.write_text(re.sub(r"^opencv-python-headless==[^ ;]+", f"opencv-python-headless=={ver}", p.read_text(), flags=re.M)) if ver else None' \
    && pip install --no-cache-dir --break-system-packages --target /opt/qd-deps \
        --extra-index-url file:///w1/simple \
        --extra-index-url file:///w2/simple \
        --extra-index-url file:///w3/simple \
        -r /tmp/requirements.txt

# ==============================================================================
# [Stage 2/2] Runtime Environment (生产运行环境)
# ==============================================================================
FROM ${BUILD_FROM}

LABEL org.opencontainers.image.authors="solarflows"
LABEL org.opencontainers.image.source="https://github.com/solarflows/HomeAssistant-Addons"

# --- 2.1 Artifacts & Runtime Libraries ---
COPY --from=builder /opt/qd-deps /opt/qd-deps
COPY --from=builder /src/qd /usr/src/app
COPY --from=builder /tmp/sys_pkgs.txt /tmp/sys_pkgs.txt

RUN apk add --no-cache \
        python3 \
        curl git openssh-client icu-data-en tzdata \
        $(cat /tmp/sys_pkgs.txt) \
    && rm -f /tmp/sys_pkgs.txt

# --- 2.2 HA Rootfs & Permissions ---
COPY rootfs /
RUN chmod a+x /etc/cont-init.d/*.sh /etc/s6-overlay/s6-rc.d/*/run /etc/s6-overlay/s6-rc.d/*/finish

# --- 2.3 Network & Healthcheck ---
ENV PYTHONPATH=/opt/qd-deps
ENV PORT=8923
EXPOSE 8923/tcp

HEALTHCHECK --interval=30s --start-period=45s --timeout=5s --retries=3 \
    CMD curl -sfo /dev/null --noproxy '*' --max-time 5 "http://127.0.0.1:8923/" || exit 1

# S6 overlay 接管启动（启动脚本: rootfs/etc/s6-overlay/s6-rc.d/qdtoday/run）
