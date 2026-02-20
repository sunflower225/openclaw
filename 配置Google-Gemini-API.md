# 配置 Google Gemini API（官方免费方案）

## Google Gemini vs Google Antigravity

### Google Antigravity（你之前用的）

- ❌ 不稳定，经常断线
- ❌ 非官方接口
- ✅ 完全免费

### Google Gemini API（推荐）

- ✅ 官方 API，稳定可靠
- ✅ 免费配额充足
- ✅ 性能接近 GPT-4
- ✅ 支持 Gemini 2.0 Flash（最新模型）

## 免费配额

Google Gemini API 免费层级：

- **每分钟**: 15 次请求
- **每天**: 1500 次请求
- **每月**: 完全免费

对于个人使用的聊天机器人，这个配额完全够用！

## 配置步骤

### 第 1 步：获取 API Key

1. 访问 Google AI Studio：

   ```
   https://aistudio.google.com/app/apikey
   ```

2. 使用你的 Google 账户登录（可以用你的 flow14662@gmail.com）

3. 点击 "Create API key" 按钮

4. 选择一个 Google Cloud 项目（或创建新项目）

5. 复制生成的 API key（格式：`AIza...`）

### 第 2 步：配置 OpenClaw

```bash
# 设置环境变量
export GOOGLE_API_KEY="你的Gemini API key"
echo 'export GOOGLE_API_KEY="你的Gemini API key"' >> ~/.profile

# 配置模型
pnpm openclaw config set agents.defaults.model.primary "google/gemini-2.0-flash-exp"
pnpm openclaw config set agents.defaults.model.fallbacks '["google/gemini-1.5-pro"]'

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist

# 测试
sleep 3
pnpm openclaw channels status --probe
```

### 第 3 步：测试

在飞书中向"小龙虾🦞"发送消息：

```
你好，你现在用的是什么模型？
```

应该回复：`google/gemini-2.0-flash-exp`

## 可用的 Gemini 模型

### Gemini 2.0（最新，推荐）

- `google/gemini-2.0-flash-exp` - 最新实验版，速度快
- `google/gemini-2.0-flash-thinking-exp` - 带推理能力

### Gemini 1.5（稳定版）

- `google/gemini-1.5-pro` - 专业版，性能强
- `google/gemini-1.5-flash` - 快速版
- `google/gemini-1.5-flash-8b` - 超轻量版

## 性能对比

| 模型               | 速度 | 智能程度 | 成本         |
| ------------------ | ---- | -------- | ------------ |
| GPT-5.2            | 快   | 最强     | 付费         |
| GPT-4o             | 快   | 很强     | 付费         |
| Gemini 2.0 Flash   | 很快 | 强       | 免费         |
| Gemini 1.5 Pro     | 中等 | 很强     | 免费         |
| Google Antigravity | 慢   | 强       | 免费但不稳定 |

## 优势

### 相比 OpenAI API

- ✅ 完全免费（无需信用卡）
- ✅ 配额充足（每天 1500 次）
- ✅ 性能接近 GPT-4
- ❌ 稍逊于 GPT-5

### 相比 Google Antigravity

- ✅ 官方 API，稳定可靠
- ✅ 不会断线
- ✅ 响应速度更快
- ✅ 有官方文档和支持

## 限制

### 免费层级限制

- 每分钟 15 次请求
- 每天 1500 次请求
- 如果超过限制，会收到 429 错误

### 如果需要更多配额

可以升级到付费版本：

- 访问：https://console.cloud.google.com/billing
- 启用计费账户
- 价格比 OpenAI 便宜很多

## 完整配置脚本

创建一个快速配置脚本：

```bash
#!/bin/bash
# 文件名：setup-gemini.sh

echo "请输入你的 Google Gemini API key:"
read -r GEMINI_KEY

# 设置环境变量
export GOOGLE_API_KEY="$GEMINI_KEY"
echo "export GOOGLE_API_KEY=\"$GEMINI_KEY\"" >> ~/.profile

# 配置 OpenClaw
cd /Users/muheng/workspace/openclaw
pnpm openclaw config set agents.defaults.model.primary "google/gemini-2.0-flash-exp"
pnpm openclaw config set agents.defaults.model.fallbacks '["google/gemini-1.5-pro"]'

# 禁用其他提供商
pnpm openclaw config set plugins.entries.google-antigravity-auth.enabled false

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist

echo "✅ Google Gemini API 配置完成！"
echo "请在飞书中测试机器人"
```

## 测试 API Key

在配置之前，先测试 API key 是否有效：

```bash
# 替换 YOUR_API_KEY 为你的实际 key
curl "https://generativelanguage.googleapis.com/v1beta/models?key=YOUR_API_KEY" | jq -r '.models[].name'
```

如果返回模型列表，说明 key 有效。

## 故障排查

### 错误：API key not valid

- 检查 key 是否正确复制
- 确认在 Google AI Studio 中创建了 key

### 错误：429 Too Many Requests

- 超过了免费配额限制
- 等待一分钟后重试
- 或升级到付费版本

### 错误：403 Forbidden

- API key 没有权限
- 重新创建 API key

## 下一步

1. 访问：https://aistudio.google.com/app/apikey
2. 创建 API key
3. 把 key 告诉我，我帮你配置
4. 或者运行上面的配置脚本

## 推荐配置

对于你的使用场景（飞书聊天机器人），推荐：

**主模型**: `google/gemini-2.0-flash-exp`

- 速度快
- 性能强
- 完全免费
- 稳定可靠

**备用模型**: `google/gemini-1.5-pro`

- 更强的推理能力
- 适合复杂问题

这个配置比 Google Antigravity 稳定得多，而且完全免费！
