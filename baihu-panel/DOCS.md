# 白虎面板

轻量级定时任务管理面板，Go 编写，支持任意可执行脚本语言。

## 快速开始

启动后访问管理面板：`http://<HA-IP>:8052`

> 首次启动自动初始化数据库，无需手动配置。

## 支持的脚本语言

直接运行任意可执行文件或脚本：

| 语言 | 示例 |
|------|------|
| Python | `python3 /app/data/scripts/task.py` |
| Node.js | `node /app/data/scripts/task.js` |
| Shell | `bash /app/data/scripts/task.sh` |
| Go | `/app/data/scripts/task` |
| Rust | `/app/data/scripts/task` |
| PHP | `php /app/data/scripts/task.php` |

## 功能特点

- 🔥 Go 编译为单一二进制，内存占用 < 20MB
- ⏱ 秒级定时任务调度
- 📦 不限语言，凡是可执行文件均可管理
- 🔔 系统通知（邮件 / Bark / Server 酱等）
- 📱 移动端适配
- 🛡️ 多用户权限管理

## 配置项

修改配置后保存并重启加载项生效；仅非空配置会作为环境变量注入，留空项保持上游默认行为（不会自动生成假密钥）。

### UI 默认可见项

| 配置项 | 类型 | 说明 |
|---|---|---|
| `BAIHU_SECRET_KEY` | `password?` | **机密环境变量 AES-GCM 加密主密钥**。上游仅支持通过环境变量注入，无法在 Web 界面或 `config.ini` 中配置；服务启动读取后会立即从进程环境销毁。启用后请妥善备份，更换会导致已有密文无法解密。 |

### 高级可选项（YAML 模式按需配置，折叠于 `schema`）

| 分类 | 配置项 | 说明 |
|---|---|---|
| 安全与反代 | `BH_SECRET` | 可选，覆盖数据库中的 JWT 会话签名密钥 |
| 安全与反代 | `BH_SERVER_URL_PREFIX` | 可选，反代子路径前缀（如 `/baihu`） |
| 安全与反代 | `BH_COOKIE_NAME` | 可选，全局会话 Cookie 名称（默认 `BHToken`） |
| 外部数据库 | `BH_DB_TYPE` / `BH_DB_HOST` / `BH_DB_PORT` / `BH_DB_USER` / `BH_DB_PASSWORD` / `BH_DB_NAME` / `BH_DB_DSN` / `BH_DB_TABLE_PREFIX` / `BH_DB_SSL_MODE` | 可选，切换 MySQL / PostgreSQL 时使用（默认 SQLite `/app/data/baihu.db`） |
| 内存回收 | `BH_CACHE_MAX_MB` / `BH_MEM_WATERMARK_RATE` / `BH_CACHE_TRIM_SPEC` | 可选，硬覆盖 Web 界面中的容器内存自适应回收参数 |

## 数据持久化

- `/app/data` — 数据库与核心配置（由 `app_config` 原生直挂，零软链，随 HA 备份持久化）
- `/data/mise` — mise 工具链与语言运行时环境（私有存储卷，不占用 HA 备份）
- `/share` — 共享脚本与跨插件数据区（由 `share` 映射）

> 脚本文件建议放在 `/share` 或 `/app/data` 目录中通过绝对路径引用。

## 上游文档

- [engigu/baihu-panel](https://github.com/engigu/baihu-panel)
