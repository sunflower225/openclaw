# 添加 OpenAI Codex OAuth 认证到 CLIProxyAPI

## 问题

CLIProxyAPI 的 Web 管理界面 (`/auth`) 被禁用了，因为需要在配置文件中设置 `secret-key`。

但实际上，CLIProxyAPI 使用**文件系统**来存储 OAuth 认证信息，不需要 Web 界面。

## 解决方案

### 方案 1：使用 CLI 工具添加 OAuth（推荐）

CLIProxyAPI 应该有内置的 CLI 命令来添加 OAuth 认证。

```bash
cd /Users/muheng/workspace/openclaw/CLIProxyAPI

# 查看帮助
./cliproxyapi --help

# 或者查看是否有 auth 相关命令
./cliproxyapi auth --help
```

### 方案 2：手动创建 OAuth 认证文件

如果没有 CLI 工具，可以手动创建认证文件。

#### 步骤 1：创建认证目录

```bash
mkdir -p ~/.cli-proxy-api
```

#### 步骤 2：获取 ChatGPT Session Token

1. 在浏览器中登录 https://chatgpt.com
2. 打开开发者工具（F12）
3. 进入 Application → Cookies → https://chatgpt.com
4. 找到名为 `__Secure-next-auth.session-token` 的 Cookie
5. 复制它的值

#### 步骤 3：创建认证文件

创建文件 `~/.cli-proxy-api/codex-business.json`：

```json
{
  "provider": "codex",
  "email": "你的ChatGPT账号邮箱",
  "session_token": "从Cookie复制的session token",
  "created_at": "2026-02-16T18:00:00Z",
  "expires_at": "2026-03-16T18:00:00Z"
}
```

#### 步骤 4：重启 CLIProxyAPI

CLIProxyAPI 会自动检测新的认证文件。

查看日志，应该会看到：

```
[info] loaded 1 file-based clients
[info] full client load complete - 1 clients (1 auth files + ...)
```

### 方案 3：使用第三方工具（最简单）

有一些第三方工具可以帮助管理 CLIProxyAPI 的 OAuth 认证：

#### ProxyPal（macOS GUI）

```bash
# 安装 ProxyPal
brew install --cask proxypal

# 或者从 GitHub 下载
# https://github.com/heyhuynhgiabuu/proxypal
```

ProxyPal 提供图形界面来管理 OAuth 认证。

#### CCS (Claude Code Switch)

```bash
# 安装 CCS
npm install -g @kaitranntt/ccs

# 添加 Codex 账户
ccs add codex
```

### 方案 4：启用管理 API（不推荐，复杂）

如果你真的想使用 Web 界面，需要修改配置文件：

```yaml
# CLIProxyAPI/config.yaml
remote-management:
  allow-remote: false # 只允许本地访问
  secret-key: "your-secret-key-here" # 设置一个密钥
  disable-control-panel: false
```

然后重启 CLIProxyAPI，访问：

```
http://localhost:8000/settings
```

## 推荐方案

我建议使用**方案 2（手动创建认证文件）**，因为：

1. 最简单直接
2. 不需要额外工具
3. 不需要修改配置

## 下一步

1. 获取你的 ChatGPT Session Token
2. 创建认证文件
3. 重启 CLIProxyAPI
4. 配置 OpenClaw

---

**你想用哪个方案？我可以帮你完成。**
