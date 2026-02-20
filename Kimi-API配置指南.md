# Kimi 2.5 API 配置指南

## Kimi 2.5 简介

Kimi K2.5 是月之暗面（Moonshot AI）在 2026 年 1 月发布的最新模型：

### 核心特性

- **1 万亿参数**（MoE 架构，每次激活 32B）
- **原生多模态**（支持图像+文本输入）
- **Agent 能力**（可以同时运行 100 个 AI 助手协作）
- **MIT 开源许可**（最强大的开源多模态模型）
- **超长上下文**（支持超长对话）

### 性能对比

| 模型             | 参数量        | 性能       | 速度 | 成本       |
| ---------------- | ------------- | ---------- | ---- | ---------- |
| GPT-5.2          | 未知          | ⭐⭐⭐⭐⭐ | 快   | 付费（贵） |
| Kimi K2.5        | 1T (32B 激活) | ⭐⭐⭐⭐   | 很快 | 便宜       |
| Gemini 2.0 Flash | 未知          | ⭐⭐⭐⭐   | 很快 | 免费       |
| Claude Sonnet 4  | 未知          | ⭐⭐⭐⭐⭐ | 中等 | 付费       |

## 价格（非常便宜！）

### Kimi K2.5 定价

- **输入**: $0.60 / 百万 tokens
- **输出**: $3.00 / 百万 tokens
- **缓存**: $0.10-0.15 / 百万 tokens（节省 75-83%）

### 对比 OpenAI

- GPT-5.2: $10-15 / 百万 tokens
- GPT-4o: $2.5-10 / 百万 tokens
- **Kimi 便宜 5-10 倍！**

### 免费额度

根据搜索结果：

- ❌ **没有完全免费的配额**
- ✅ 新账户有**少量试用额度**
- ✅ 最低充值 **$1-5** 即可开始使用
- ✅ 充值 $5 送 $5 优惠券

**结论**：Kimi 不是完全免费，但非常便宜（比 OpenAI 便宜 5-10 倍）

## 如何获取 Kimi API Key

### 第 1 步：注册账户

访问 Moonshot AI 开放平台：

```
https://platform.moonshot.cn/
```

使用手机号或邮箱注册。

### 第 2 步：充值

1. 进入控制台
2. 点击"充值"
3. 最低充值 $1-5（约 7-35 元人民币）
4. 支持支付宝、微信支付

### 第 3 步：创建 API Key

1. 在控制台找到"API 密钥管理"
2. 点击"创建新密钥"
3. 复制生成的 API key

## 配置 OpenClaw

### 方法 1：使用官方 Moonshot 提供商

```bash
# 设置环境变量
export MOONSHOT_API_KEY="你的Kimi API key"
echo 'export MOONSHOT_API_KEY="你的Kimi API key"' >> ~/.profile

# 配置模型
pnpm openclaw config set agents.defaults.model.primary "moonshot/kimi-k2.5"
pnpm openclaw config set agents.defaults.model.fallbacks '["moonshot/kimi-k2", "moonshot/kimi-k2-turbo"]'

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### 方法 2：使用 OpenAI 兼容接口

Kimi API 兼容 OpenAI 格式：

```bash
# 设置环境变量
export OPENAI_API_KEY="你的Kimi API key"
export OPENAI_BASE_URL="https://api.moonshot.cn/v1"
echo 'export OPENAI_API_KEY="你的Kimi API key"' >> ~/.profile
echo 'export OPENAI_BASE_URL="https://api.moonshot.cn/v1"' >> ~/.profile

# 配置模型
pnpm openclaw config set agents.defaults.model.primary "openai/moonshot-v1-128k"

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

## 可用模型

### Kimi K2.5 系列（最新）

- `kimi-k2.5` - 标准版（推荐）
- `kimi-k2.5-thinking` - 带推理模式

### Kimi K2 系列

- `kimi-k2` - 标准版
- `kimi-k2-turbo` - 快速版

### 上下文长度

- 支持 128K tokens 上下文
- 部分模型支持更长上下文

## 优势

### 相比 OpenAI

- ✅ 价格便宜 5-10 倍
- ✅ 中文理解能力更强
- ✅ 超长上下文支持
- ✅ Agent 协作能力
- ❌ 英文能力稍弱

### 相比 Google Gemini

- ✅ 中文能力更强
- ✅ 更稳定（官方 API）
- ✅ Agent 能力更强
- ❌ 需要付费（但很便宜）

### 相比 Google Antigravity

- ✅ 官方 API，稳定可靠
- ✅ 不会断线
- ✅ 响应速度快
- ❌ 需要少量付费

## 推荐方案对比

### 方案 1: Kimi K2.5（推荐，性价比最高）

- 💰 成本: $1-5 起步，约 $5-10/月
- ⭐ 性能: 很强（接近 GPT-4）
- 🇨🇳 中文: 优秀
- 🔧 稳定性: 很好
- **适合**: 预算有限但想要高性能

### 方案 2: Google Gemini（完全免费）

- 💰 成本: 免费
- ⭐ 性能: 强
- 🇨🇳 中文: 良好
- 🔧 稳定性: 很好
- **适合**: 完全不想付费

### 方案 3: OpenAI GPT-5（最强但贵）

- 💰 成本: $20-50/月
- ⭐ 性能: 最强
- 🇨🇳 中文: 优秀
- 🔧 稳定性: 最好
- **适合**: 预算充足，追求最强性能

## 配置脚本

创建快速配置脚本：

```bash
#!/bin/bash
# 文件名：setup-kimi.sh

echo "==================================="
echo "Kimi K2.5 API 配置"
echo "==================================="
echo ""
echo "请输入你的 Kimi API key:"
echo "（从 https://platform.moonshot.cn/ 获取）"
read -r KIMI_KEY

if [ -z "$KIMI_KEY" ]; then
    echo "❌ 错误：API key 不能为空"
    exit 1
fi

# 设置环境变量
export MOONSHOT_API_KEY="$KIMI_KEY"
echo "export MOONSHOT_API_KEY=\"$KIMI_KEY\"" >> ~/.profile

echo "配置 OpenClaw..."
cd /Users/muheng/workspace/openclaw

# 配置模型
pnpm openclaw config set agents.defaults.model.primary "moonshot/kimi-k2.5"
pnpm openclaw config set agents.defaults.model.fallbacks '["moonshot/kimi-k2", "moonshot/kimi-k2-turbo"]'

echo "重启 Gateway..."
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist

echo ""
echo "==================================="
echo "✅ Kimi K2.5 API 配置完成！"
echo "==================================="
echo ""
echo "配置详情："
echo "- 主模型: moonshot/kimi-k2.5"
echo "- 备用模型: kimi-k2, kimi-k2-turbo"
echo "- 价格: $0.60/$3.00 per M tokens"
echo ""
echo "请在飞书中向'小龙虾🦞'发送消息测试"
```

## 我的推荐

根据你的情况（不想用不稳定的 Google Antigravity，但 OpenAI 太贵）：

**推荐方案 1: Kimi K2.5**

- 只需充值 $5（约 35 元）
- 可以用很久（比 OpenAI 便宜 5-10 倍）
- 中文能力优秀
- 稳定可靠

**推荐方案 2: Google Gemini（如果完全不想付费）**

- 完全免费
- 每天 1500 次请求
- 性能也不错

## 下一步

你想选择哪个方案？

1. **Kimi K2.5**（便宜，性价比高）- 我帮你配置
2. **Google Gemini**（完全免费）- 我帮你配置
3. **OpenAI GPT-5**（最强但贵）- 需要你先充值

告诉我你的选择，我立即帮你配置！
