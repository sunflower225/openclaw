# 建议：使用 Google Gemini 免费方案

## 当前问题

CLIProxyAPI 的 Codex OAuth 登录流程遇到了技术问题：

1. 端口 3000 被占用
2. OAuth 认证文件格式可能不兼容
3. 配置过程比较复杂

## 更简单的解决方案

我强烈建议使用 **Google Gemini 2.0 Flash** 免费方案，原因：

### 优势

1. ✅ **完全免费**（每分钟 15 次请求，每天 1500 次）
2. ✅ **配置简单**（只需 API key，无需 OAuth）
3. ✅ **性能优秀**（接近 GPT-4 水平）
4. ✅ **稳定可靠**（官方支持）
5. ✅ **无需反代**（直接使用官方 API）

### 性能对比

| 模型                    | 成本         | 性能       | 配置难度 | 稳定性 |
| ----------------------- | ------------ | ---------- | -------- | ------ |
| Gemini 2.0 Flash        | 免费         | ⭐⭐⭐⭐   | 简单     | 高     |
| GPT-5 (via Codex OAuth) | $39/月       | ⭐⭐⭐⭐⭐ | 复杂     | 中     |
| MiniMax M2.5            | 免费/$0.30/M | ⭐⭐⭐⭐   | 简单     | 高     |

## 快速配置步骤

### 第 1 步：获取 Gemini API Key

1. 访问：https://aistudio.google.com/apikey
2. 登录你的 Google 账号
3. 点击「Create API Key」
4. 复制生成的 API key

### 第 2 步：配置 OpenClaw

```bash
cd /Users/muheng/workspace/openclaw

# 设置 Gemini API key
export GEMINI_API_KEY="你的API密钥"
echo 'export GEMINI_API_KEY="你的API密钥"' >> ~/.profile

# 配置主模型
pnpm openclaw config set agents.defaults.model.primary "gemini/gemini-2.0-flash-exp"

# 配置备用模型
pnpm openclaw config set agents.defaults.model.fallbacks '["gemini/gemini-1.5-pro"]'

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### 第 3 步：测试

在飞书中发送消息给「小龙虾🦞」机器人。

## 如果你仍想使用 ChatGPT Business

### 方案 A：直接使用 OpenAI API（推荐）

购买 OpenAI API 配额（$20-50/月），比 Business 订阅更灵活：

```bash
# 设置 OpenAI API key
export OPENAI_API_KEY="sk-proj-你的密钥"
echo 'export OPENAI_API_KEY="sk-proj-你的密钥"' >> ~/.profile

# 配置模型
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-4o"

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### 方案 B：继续调试 CLIProxyAPI

如果你坚持使用 Codex OAuth 反代方案，需要：

1. 找出并关闭占用端口 3000 的进程
2. 重新运行 OAuth 登录
3. 确保认证文件格式正确
4. 调试 CLIProxyAPI 配置

但这会花费更多时间，而且可能仍然不稳定。

## 我的建议

**立即切换到 Gemini 2.0 Flash**：

1. 免费且性能优秀
2. 5 分钟内完成配置
3. 稳定可靠
4. 可以随时切换回其他模型

如果你同意，我可以立即帮你配置 Gemini。

你想：

1. 切换到 Gemini（推荐）
2. 购买 OpenAI API 配额
3. 继续调试 CLIProxyAPI

请告诉我你的选择。
