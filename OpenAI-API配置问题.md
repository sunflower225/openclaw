# OpenAI API 配额问题解决方案

## 问题

当前 API key 报错：

```
You exceeded your current quota, please check your plan and billing details.
```

## 原因分析

你提供的 API key 是**项目级别的 key**：

```text
sk-proj-REDACTED
```

**重要说明**：

- ChatGPT Business 订阅（网页版/应用）≠ OpenAI API 配额
- ChatGPT Business 让你在网页和应用中无限使用 GPT-5
- 但 API 访问需要单独的配额和付费

## 解决方案

### 方案 1: 购买 API 配额（推荐）

1. 访问 OpenAI 平台：https://platform.openai.com/settings/organization/billing/overview

2. 添加付费方式并充值：
   - 点击 "Add payment method"
   - 添加信用卡
   - 充值（建议至少 $10-20）

3. 获取新的 API key：
   - 访问：https://platform.openai.com/api-keys
   - 点击 "Create new secret key"
   - 选择 "All" 权限
   - 复制新的 key（格式：`sk-...`，不是 `sk-proj-...`）

4. 更新 OpenClaw 配置：

```bash
# 更新环境变量
export OPENAI_API_KEY="你的新key"
echo 'export OPENAI_API_KEY="你的新key"' >> ~/.profile

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### 方案 2: 使用其他免费/便宜的 AI 服务

如果不想为 API 付费，可以考虑：

#### A. 使用 Google Gemini（免费）

```bash
# 获取 Gemini API key（免费）
# 访问：https://aistudio.google.com/app/apikey

# 配置
pnpm openclaw config set agents.defaults.model.primary "google/gemini-2.0-flash-exp"
export GOOGLE_API_KEY="你的Gemini key"
echo 'export GOOGLE_API_KEY="你的Gemini key"' >> ~/.profile

# 重启
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

#### B. 使用 Anthropic Claude（需付费但便宜）

```bash
# 获取 Claude API key
# 访问：https://console.anthropic.com/settings/keys

# 配置
pnpm openclaw config set agents.defaults.model.primary "anthropic/claude-sonnet-4"
export ANTHROPIC_API_KEY="你的Claude key"
echo 'export ANTHROPIC_API_KEY="你的Claude key"' >> ~/.profile

# 重启
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

#### C. 继续使用 Google Antigravity（免费但不稳定）

```bash
# 重新启用 Google Antigravity
pnpm openclaw config set plugins.entries.google-antigravity-auth.enabled true
pnpm openclaw config set agents.defaults.model.primary "google-antigravity/gemini-3-flash"

# 重启
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### 方案 3: 使用本地模型（完全免费）

使用 Ollama 运行本地模型：

```bash
# 安装 Ollama
brew install ollama

# 启动 Ollama 服务
ollama serve &

# 下载模型（例如 Llama 3）
ollama pull llama3

# 配置 OpenClaw
pnpm openclaw config set agents.defaults.model.primary "ollama/llama3"

# 重启
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

## ChatGPT Business vs OpenAI API

### ChatGPT Business 订阅包含：

- ✅ 网页版 ChatGPT 无限使用
- ✅ 移动应用无限使用
- ✅ GPT-5 访问
- ✅ 图像生成、文件上传等功能
- ❌ **不包含** API 配额

### OpenAI API 需要：

- 单独的付费账户
- 按使用量计费（每 1M tokens 约 $2-15，取决于模型）
- 需要添加信用卡并充值

## 推荐方案

根据你的需求：

1. **如果预算充足**：购买 OpenAI API 配额（方案 1）
   - 优点：最强大的模型，最稳定
   - 成本：约 $10-50/月（取决于使用量）

2. **如果想免费使用**：使用 Google Gemini（方案 2A）
   - 优点：完全免费，性能不错
   - 缺点：有速率限制

3. **如果想完全离线**：使用 Ollama 本地模型（方案 3）
   - 优点：完全免费，隐私保护
   - 缺点：需要较好的硬件，性能不如云端模型

## 下一步

请告诉我你想选择哪个方案，我来帮你配置。
