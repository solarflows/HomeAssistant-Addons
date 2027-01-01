#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
# ==============================================================================
# CLIProxyAPI 初始化脚本
# ==============================================================================
# 数据布局:
#   /config/config.yaml                    主配置（首次启动生成，之后由面板接管）
#   /config/auths/                         OAuth 凭据（随 HA 备份一起保存）
#   /config/management_key.txt             管理密钥明文副本（面板登录用）
#   /data/cliproxyapi/{logs,plugins,static} 日志/插件/面板缓存（不参与 HA 备份）
# ==============================================================================
set -e

bashio::log.info "Initializing CLIProxyAPI..."

CONFIG_DIR="/config"
DATA_DIR="/data/cliproxyapi"
CONFIG_FILE="${CONFIG_DIR}/config.yaml"
AUTH_DIR="${CONFIG_DIR}/auths"

################
# YAML HELPERS #
################
# set_yaml_scalar <file> <section> <key> <yaml-value>
#   设置 <section>.<key> 标量：键存在则原行替换；段存在则段尾插入；否则追加整段。
#   值需预先渲染（yaml_quote 转义或裸值）。用 index()/substr() 而非正则，兼容 mawk。
set_yaml_scalar() {
    local file="$1" section="$2" key="$3" value="$4"
    local tmp="${file}.tmp"
    if YAML_VALUE="${value}" awk -v section="${section}" -v key="${key}" '
        BEGIN { state = 0 }
        {
            if (state == 0) {
                if (index($0, section ":") == 1) { print; state = 1; next }
                print; next
            }
            if (state == 1) {
                if (index($0, "  " key ":") == 1) {
                    print "  " key ": " ENVIRON["YAML_VALUE"]
                    state = 2; next
                }
                if ($0 != "" && substr($0, 1, 1) != " " && substr($0, 1, 1) != "#") {
                    print "  " key ": " ENVIRON["YAML_VALUE"]
                    state = 2
                    print; next
                }
                print; next
            }
            print
        }
        END {
            if (state == 1) {
                print "  " key ": " ENVIRON["YAML_VALUE"]
            } else if (state == 0) {
                print ""
                print section ":"
                print "  " key ": " ENVIRON["YAML_VALUE"]
            }
        }
    ' "${file}" > "${tmp}"; then
        mv "${tmp}" "${file}"
    else
        rm -f "${tmp}"
        bashio::log.error "set_yaml_scalar: 写入 ${section}.${key} 失败"
        return 1
    fi
}

# yaml_quote <string> → YAML 双引号标量（转义反斜杠与双引号）
yaml_quote() {
    local s=${1//\\/\\\\}
    s=${s//\"/\\\"}
    printf '"%s"' "${s}"
}

# validate_cpa_config <file>
#   校验 CLIProxyAPI 配置文件有效性:
#   1. 文件存在且非空 (-s)
#   2. 根级必须符合 YAML Mapping 规范 (无裸冒号、无非法缩进、无顶层未缩进列表项)
#   3. 包含至少一个已知核心键 (config-version, server, management, access, oauth, observability, requests, port)
validate_cpa_config() {
    local file="$1"
    [ ! -s "${file}" ] && return 1
    awk '
        BEGIN { valid = 1; has_known_key = 0 }
        {
            if ($0 ~ /^[ \t]*#/ || $0 ~ /^[ \t]*$/ || $0 ~ /^---/ || $0 ~ /^\.\.\./) { next }
            if ($0 ~ /^\t/) { valid = 0; exit 1 }
            if ($0 ~ /^[ \t]+/) { next }
            if ($0 !~ /^[a-zA-Z0-9_-]+:/) { valid = 0; exit 1 }
            if ($0 ~ /^(config-version|server|management|access|oauth|observability|requests|port):/) {
                has_known_key = 1
            }
        }
        END {
            if (!valid || !has_known_key) { exit 1 }
            exit 0
        }
    ' "${file}"
}

################
# DIRS         #
################
# ---- 双轨存量自愈平滑迁移（一次性探测老 Core /legacy_ha 目录） ----
if [ ! -f /config/.migrated_from_legacy ]; then
    if [ -d "/legacy_ha/cliproxyapi" ] && [ ! -f "${CONFIG_FILE}" ]; then
        bashio::log.info "检测到历史 Core 存量数据，自动平铺至 /config 根目录..."
        cp -an /legacy_ha/cliproxyapi/. /config/ 2>/dev/null || true
        touch /config/.migrated_from_legacy
        echo "/legacy_ha/cliproxyapi" > /run/migration_cleanup_pending
    else
        touch /config/.migrated_from_legacy
    fi
fi

mkdir -p "${CONFIG_DIR}" "${AUTH_DIR}" \
         "${DATA_DIR}/logs" "${DATA_DIR}/plugins" "${DATA_DIR}/static" "${DATA_DIR}/discovery"

# 兼容存量配置中可能硬编码的旧 auth-dir 路径
mkdir -p /config/cliproxyapi
ln -sfn "${AUTH_DIR}" /config/cliproxyapi/auths

################
# CONFIG FILE  #
################
# 仅首次启动生成；之后配置由用户/管理面板与选项同步共同接管（seed-once + 选项回写）
FIRST_START=0
if [ ! -f "${CONFIG_FILE}" ]; then
    FIRST_START=1
elif ! validate_cpa_config "${CONFIG_FILE}"; then
    CORRUPT_BACKUP="${CONFIG_FILE}.corrupted.$(date +%Y%m%d%H%M%S 2>/dev/null || echo "bak")"
    cp -f "${CONFIG_FILE}" "${CORRUPT_BACKUP}"
    bashio::log.error "主配置 ${CONFIG_FILE} 语法损坏或非有效 YAML Mapping 结构！"
    bashio::log.warning "已将损坏文件备份至: ${CORRUPT_BACKUP}"
    bashio::log.info "正在自动重建默认有效配置以自愈恢复服务..."
    rm -f "${CONFIG_FILE}"
    FIRST_START=1
fi

if [ "${FIRST_START}" = "1" ]; then
    if [ -s "${CONFIG_DIR}/management_key.txt" ]; then
        MANAGEMENT_KEY=$(cat "${CONFIG_DIR}/management_key.txt")
        bashio::log.info "复用现有管理密钥副本: ${CONFIG_DIR}/management_key.txt"
    else
        MANAGEMENT_KEY="$(head -c 24 /dev/urandom | od -An -tx1 | tr -d ' \n')"
        printf '%s' "${MANAGEMENT_KEY}" > "${CONFIG_DIR}/management_key.txt"
        chmod 600 "${CONFIG_DIR}/management_key.txt"
        bashio::log.warning "已生成随机管理密钥: ${MANAGEMENT_KEY}（保存在 ${CONFIG_DIR}/management_key.txt，用于登录管理面板）"
    fi

    INITIAL_API_KEY="sk-$(head -c 16 /dev/urandom | od -An -tx1 | tr -d ' \n')"
    printf '%s' "${INITIAL_API_KEY}" > "${CONFIG_DIR}/api_key.txt"
    chmod 600 "${CONFIG_DIR}/api_key.txt"
    bashio::log.info "已生成随机客户端 API Key: ${INITIAL_API_KEY}（保存在 ${CONFIG_DIR}/api_key.txt，解除安全模式）"

    # YAML 双引号字符串转义（防注入/解析失败）
    MANAGEMENT_KEY_ESC=${MANAGEMENT_KEY//\\/\\\\}
    MANAGEMENT_KEY_ESC=${MANAGEMENT_KEY_ESC//\"/\\\"}

    PROXY_URL=$(bashio::config 'PROXY_URL' '')
    [ "${PROXY_URL}" = "null" ] && PROXY_URL=""

    {
        cat << 'YAML'
# CLIProxyAPI v8 配置（由 addon 首次启动生成）
config-version: 8

# 监听设置（host 留空绑定所有接口；port 必须显式设置，否则上游绑定 :0 随机端口）
server:
  host: ""
  port: 8317

# 管理 API / 管理面板
management:
  # 允许非本机（局域网浏览器）访问管理 API；管理面板本身仍需密钥
  allow-remote: true
  disable-control-panel: false
  # 管理面板 GitHub 仓库（CPAMP 轻量版，CPA 会按此自动更新面板）
  panel-github-repository: "https://github.com/cpamp-hq/cpamp"
  # 远程管理 API base-url（TUI 客户端用，可留空）
YAML
        printf '  secret-key: "%s"\n' "${MANAGEMENT_KEY_ESC}"
        cat << 'YAML'

# 客户端访问密钥（自动注入强密钥以解除安全拦截模式，可在管理面板按需维护）
access:
  api-keys:
YAML
        printf '    - "%s"\n' "${INITIAL_API_KEY}"
        cat << 'YAML'

# OAuth/文件凭据目录（持久化，随 HA 备份）
oauth:
  auth-dir: "${AUTH_DIR}"
YAML
        if [ -n "${PROXY_URL}" ]; then
            PROXY_URL_ESC=${PROXY_URL//\\/\\\\}
            PROXY_URL_ESC=${PROXY_URL_ESC//\"/\\\"}
            printf '\n# 上游请求代理（也可在管理面板中修改）\nrequests:\n  proxy-url: "%s"\n' "${PROXY_URL_ESC}"
        fi
    } > "${CONFIG_FILE}"

    bashio::log.info "已生成默认配置: ${CONFIG_FILE}"
    bashio::log.info "管理密钥同时保存在: ${CONFIG_DIR}/management_key.txt"

    # 记录本次实际写入配置的选项值（下次启动据此判断选项是否变更）
    jq -n --arg pu "${PROXY_URL}" '{PROXY_URL: $pu}' > "${CONFIG_DIR}/options_applied.json"
fi

################
# PORT MIGRATION #
################
# 上游 v8 布局中 server.port 无默认值：缺失时绑定 :0（随机端口），
# HA 端口映射随之失效。旧版 addon 生成的配置缺少该字段，此处补齐
#（同时识别 legacy 顶层 port，避免重复注入）。
HAS_PORT=$(awk '
    /^server:/ { in_server = 1; next }
    /^[^ #]/ { in_server = 0 }
    in_server && /^  port:/ { found = 1 }
    /^port:/ { found = 1 }
    END { print (found ? "1" : "") }
' "${CONFIG_FILE}")
if [ -z "${HAS_PORT}" ]; then
    set_yaml_scalar "${CONFIG_FILE}" server port 8317
    bashio::log.info "已补写 server.port: 8317（修复 :0 随机端口绑定）"
fi

################
# SAFE MODE HEAL #
################
# 存量配置自愈：若仍包含模板密钥 your-api-key-1，自动生成随机强密钥替换以解除 Safe Mode 阻断
if grep -q 'your-api-key-1' "${CONFIG_FILE}" 2>/dev/null; then
    AUTO_API_KEY="sk-$(head -c 16 /dev/urandom | od -An -tx1 | tr -d ' \n')"
    sed -i "s/your-api-key-1/${AUTO_API_KEY}/g" "${CONFIG_FILE}"
    printf '%s' "${AUTO_API_KEY}" > "${CONFIG_DIR}/api_key.txt"
    chmod 600 "${CONFIG_DIR}/api_key.txt"
    bashio::log.warning "检测到模板密钥 your-api-key-1，已自动自愈替换为: ${AUTO_API_KEY}（安全拦截模式已自动解除）"
fi

################
# OPTION SYNC  #
################
# 选项 → 配置回写：
# 仅针对冷启动基础设施选项（PROXY_URL），管理密钥由 Web 面板自治，不参与同步
SIDECAR="${CONFIG_DIR}/options_applied.json"
OPT_PROXY=$(bashio::config 'PROXY_URL' '')
[ "${OPT_PROXY}" = "null" ] && OPT_PROXY=""

# 首启已写入正确的 sidecar，跳过同步避免误判
if [ "${FIRST_START}" != "1" ]; then
    if [ ! -f "${SIDECAR}" ]; then
        # 旧版本升级：无同步状态，视当前选项为已应用
        jq -n --arg pu "${OPT_PROXY}" '{PROXY_URL: $pu}' > "${SIDECAR}"
        bashio::log.info "已初始化选项同步状态（不改动现有配置）"
    else
        APPLIED_PROXY=""
        if [ -s "${SIDECAR}" ] && jq -e 'type == "object"' "${SIDECAR}" >/dev/null 2>&1; then
            APPLIED_PROXY=$(jq -r '.PROXY_URL // ""' "${SIDECAR}")
        elif [ -s "${SIDECAR}" ]; then
            bashio::log.warning "options_applied.json 不是有效 JSON，视为未同步（非空选项将重新写入配置）"
        fi

        if [ -n "${OPT_PROXY}" ] && [ "${OPT_PROXY}" != "${APPLIED_PROXY}" ]; then
            set_yaml_scalar "${CONFIG_FILE}" requests proxy-url "$(yaml_quote "${OPT_PROXY}")"
            bashio::log.info "PROXY_URL 选项已变更，已回写 requests.proxy-url"
        fi

        # sidecar 镜像当前选项值
        jq -n --arg pu "${OPT_PROXY}" '{PROXY_URL: $pu}' > "${SIDECAR}"
    fi
fi

################
# SYMLINKS     #
################
# 上游默认认证目录 → 持久化 auths（配置中已显式指定 auth-dir，此处为双保险）
ln -sfn "${AUTH_DIR}" /root/.cli-proxy-api

# 应用工作目录内的相对路径 → 持久化 /data
ln -sfn "${DATA_DIR}/logs" /CLIProxyAPI/logs
ln -sfn "${DATA_DIR}/plugins" /CLIProxyAPI/plugins
ln -sfn "${CONFIG_FILE}" /CLIProxyAPI/config.yaml

################
# PANEL SEED   #
################
# 管理面板种子文件（构建时固定版本；CPA 联网后会按 panel-github-repository 自动更新）
if [ ! -s "${DATA_DIR}/static/management.html" ]; then
    cp -f /opt/cliproxyapi-seed/management.html "${DATA_DIR}/static/management.html"
    bashio::log.info "已从镜像种子恢复 CPAMP 管理面板（联网后将自动检查更新）"
fi

# 适配 Ingress 动态子路径（检测并修正前端获取相对 Base 路径，兼容直接端口直连）
if [ -s "${DATA_DIR}/static/management.html" ]; then
    sed -i 's|ss=()=>{try{let{protocol:e,hostname:t,port:n}=window.location;return rs(`${e}//${t}${n?`:${n}`:``}`)}|ss=()=>{try{let{protocol:e,hostname:t,port:n,pathname:m}=window.location;let p=m.replace(/\\/management\\.html.*/i,``);return rs(`${e}//${t}${n?`:${n}`:``}${p}`)}|g' "${DATA_DIR}/static/management.html" 2>/dev/null || true
fi

################
# CPAMP V2 MODE #
################
PANEL_MODE=$(bashio::config 'PANEL_MODE' 'lite')
[ "${PANEL_MODE}" = "null" ] || [ -z "${PANEL_MODE}" ] && PANEL_MODE="lite"

if [ "${PANEL_MODE}" = "full" ]; then
    CPAMP_DATA_DIR="${CONFIG_DIR}/cpamp"
    CPAMP_RUN_DIR="/run/cpamp"
    mkdir -p "${CPAMP_DATA_DIR}" "${CPAMP_RUN_DIR}"
    chmod 700 "${CPAMP_DATA_DIR}" "${CPAMP_RUN_DIR}"

    # CPAMP 管理员密钥（首次启用时生成并持久化，不回填 HA Options）
    ADMIN_KEY_FILE="${CONFIG_DIR}/cpamp_admin_key.txt"
    if [ ! -s "${ADMIN_KEY_FILE}" ]; then
        CPAMP_ADMIN_KEY="cpamp_$(head -c 24 /dev/urandom | od -An -tx1 | tr -d ' \n')"
        printf '%s' "${CPAMP_ADMIN_KEY}" > "${ADMIN_KEY_FILE}"
        chmod 600 "${ADMIN_KEY_FILE}"
        bashio::log.warning "已生成 CPAMP v2 管理员密钥: ${CPAMP_ADMIN_KEY}"
        bashio::log.warning "该密钥同时保存于 ${ADMIN_KEY_FILE}（完整面板 :18317 登录使用，请妥善保存）"
    fi

    # 内部 ingress-control 共享令牌（单次启动作用域，仅 cpamp 与 cpamp-ingress loopback 通信）
    CONTROL_TOKEN_FILE="${CPAMP_RUN_DIR}/ingress-control.token"
    if [ ! -s "${CONTROL_TOKEN_FILE}" ]; then
        head -c 32 /dev/urandom | od -An -tx1 | tr -d ' \n' > "${CONTROL_TOKEN_FILE}"
        chmod 600 "${CONTROL_TOKEN_FILE}"
    fi

    printf 'full\n' > "${CPAMP_RUN_DIR}/enabled"
    bashio::log.info "PANEL_MODE=full: CPAMP v2 外接控制面已就绪（对外 :18317，数据目录 ${CPAMP_DATA_DIR}）"
else
    rm -f /run/cpamp/enabled
    bashio::log.info "PANEL_MODE=${PANEL_MODE}: 仅启用轻量面板模式（:8317 + Ingress :8071）"
fi

bashio::log.info "CLIProxyAPI initialization completed"