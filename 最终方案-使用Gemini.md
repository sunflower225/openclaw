# 最终方案：使用 Google Gemini 免费 API

## 问题总结

1. **OpenAI API**: 需要付费，你的 Business 订阅不包含 API 配额
2. **Puter MiniMax**: 需要前端用户认证，不适合后端使用
3. **MiniMax 官方**: 需要充值（虽然便宜）

## 推荐方案：Google Gemini（完全免费）

Google Gemini API 是最佳选择：

- ✅ 完全免费
- ✅ 每天 1500 次请求
- ✅ 官方 API，稳定可靠
- ✅ 性能接近 GPT-4
- ✅ 无需信用卡

## 配置步骤

### 第 1 步：获取 Gemini API Key

1. 访问 Google AI Studio：

   ```
   https://aistudio.google.com/app/apikey
   ```

2. 使用你的 Google 账户登录（可以用 flow14662@gmail.com）

3. 点击 "Create API key" 按钮

4. 选择一个 Google Cloud 项目（或创建新项目）

5. 复制生成的 API key（格式：`AIza...`）

### 第 2 步：配置 OpenClaw

```bash
# 设置环境变量
export GOOGLE_API_KEY="你的Gemini API key"
echo 'export GOOGLE_API_KEY="你的Gemini API key"' >> ~/.profile

# 清除 OpenAI 配置
unset OPENAI_BASE_URL
unset OPENAI_API_KEY

# 配置模型
cd /Users/muheng/workspace/openclaw
pnpm openclaw config set agents.defaults.model.primary "google/gemini-2.0-flash-exp"
pnpm openclaw config set agents.defaults.model.fallbacks '["google/gemini-1.5-pro"]'

# 更新 Gateway plist（移除 OpenAI 环境变量）
# 然后重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### 第 3 步：测试

在飞书中向"小龙虾🦞"发送消息：

```
你好，你现在用的是什么模型？
```

应该回复：`google/gemini-2.0-flash-exp`

## 优势

### 相比其他方案

- ✅ 完全免费（无需信用卡）
- ✅ 配额充足（每天 1500 次）
- ✅ 官方支持，稳定可靠
- ✅ 配置简单，无需代理
- ✅ 性能强（接近 GPT-4）
- ✅ 中文能力好

### 性能对比

- **Gemini 2.0 Flash**: 速度快，性能强
- **Gemini 1.5 Pro**: 更强的推理能力
- 都是免费的！

## 可用模型

- `google/gemini-2.0-flash-exp` - 最新实验版（推荐）
- `google/gemini-1.5-pro` - 专业版
- `google/gemini-1.5-flash` - 快速版
- `google/gemini-1.5-flash-8b` - 超轻量版

## 免费配额

- **每分钟**: 15 次请求
- **每天**: 1500 次请求
- **完全免费**，无需信用卡

对于个人使用的聊天机器人，这个配额完全够用！

## 如果需要更多配额

可以升级到付费版本：

- 访问：https://console.cloud.google.com/billing
- 启用计费账户
- 价格比 OpenAI 便宜很多

## 下一步

1. 访问 https://aistudio.google.com/app/apikey
2. 创建 API key
3. 告诉我 key，我帮你配置
4. 在飞书中测试机器人

这是目前最简单、最稳定、完全免费的方案！
