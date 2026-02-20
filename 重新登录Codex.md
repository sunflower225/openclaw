# 重新登录 Codex OAuth

## 问题

虽然看到了 OAuth 回调成功的消息，但认证文件没有被保存到 `~/.cli-proxy-api/` 目录。

## 可能的原因

1. OAuth 流程没有完全完成
2. 权限问题导致无法写入文件
3. 需要等待进程完全结束

## 解决方案

### 方案 1：重新运行 OAuth 登录（推荐）

```bash
cd /Users/muheng/workspace/openclaw/CLIProxyAPI

# 确保目录存在且有写权限
mkdir -p ~/.cli-proxy-api
chmod 755 ~/.cli-proxy-api

# 重新运行 OAuth 登录
./cliproxyapi -codex-login -config config.yaml
```

**重要提示**：

1. 等待浏览器自动打开
2. 完成 ChatGPT 登录和授权
3. 看到成功页面后，**等待 10-15 秒**
4. 确保终端显示 "Authentication saved" 或类似消息
5. 按 Ctrl+C 退出（如果没有自动退出）

### 方案 2：手动创建认证文件

如果 OAuth 登录一直有问题，可以手动创建认证文件。

#### 步骤 1：获取 Session Token

1. 在浏览器中访问 https://chatgpt.com
2. 确保已登录你的 ChatGPT Business 账号
3. 打开开发者工具（F12 或 Cmd+Option+I）
4. 进入 **Application** 标签页
5. 左侧选择 **Cookies** → **https://chatgpt.com**
6. 找到名为 `__Secure-next-auth.session-token` 的 Cookie
7. 复制它的 **Value**（很长的字符串）

#### 步骤 2：创建认证文件

创建文件 `~/.cli-proxy-api/codex-business.json`：

```bash
cat > ~/.cli-proxy-api/codex-business.json << 'EOF'
{
  "provider": "codex",
  "email": "你的ChatGPT邮箱",
  "session_token": "粘贴从Cookie复制的session token",
  "access_token": "",
  "refresh_token": "",
  "expires_at": "2026-03-16T00:00:00Z"
}
EOF
```

**注意**：

- 将 `你的ChatGPT邮箱` 替换为你的实际邮箱
- 将 `粘贴从Cookie复制的session token` 替换为从浏览器复制的 token
- `expires_at` 可以设置为未来的日期（通常 session token 有效期是 30 天）

#### 步骤 3：验证文件

```bash
# 检查文件是否创建成功
ls -la ~/.cli-proxy-api/

# 查看文件内容（确保格式正确）
cat ~/.cli-proxy-api/codex-business.json
```

### 方案 3：使用环境变量（临时测试）

如果只是想快速测试，可以直接使用 session token 作为 API key：

```bash
# 获取 session token（从浏览器 Cookie）
export OPENAI_API_KEY="session-token-from-browser"
export OPENAI_BASE_URL="https://chatgpt.com/backend-api"

# 测试
curl -X POST https://chatgpt.com/backend-api/conversation \
  -H "Authorization: Bearer $OPENAI_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"action":"next","messages":[{"role":"user","content":{"content_type":"text","parts":["Hello"]}}],"model":"gpt-4"}'
```

但这种方法**不推荐**，因为：

- Session token 会过期
- 不是标准的 OpenAI API 格式
- OpenClaw 可能无法正确处理

## 推荐流程

1. **先尝试方案 1**（重新运行 OAuth 登录）
2. 如果还是失败，**使用方案 2**（手动创建认证文件）
3. 验证认证文件存在后，启动 CLIProxyAPI 服务器
4. 配置 OpenClaw

## 下一步

你想用哪个方案？我可以帮你完成。

如果选择方案 2（手动创建），请：

1. 从浏览器获取 session token
2. 告诉我你的 ChatGPT 邮箱（或者我可以用占位符）
3. 我会帮你创建认证文件
