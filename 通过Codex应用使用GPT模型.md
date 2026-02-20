# 通过 Codex 应用使用 ChatGPT Business 的 GPT 模型

## 你说的对！

确实有人通过 **Codex 应用的 OAuth 认证** 来使用 ChatGPT Business 订阅中的模型，包括 GPT-5 和 Codex 模型。

## 原理

### ChatGPT Business 包含什么

你的 ChatGPT Business 订阅（$39/月）包含：

- ✅ GPT-5 无限使用（网页/应用）
- ✅ Codex 应用访问权限
- ✅ GPT-5.2-Codex 模型
- ❌ **不包含** 直接的 API 访问

### 反代方案

有开源项目可以：

1. 通过 Codex 应用的 OAuth 登录
2. 获取你的 session token
3. 将其包装成 OpenAI 兼容的 API
4. 让你通过 API 方式使用 Business 订阅的模型

## 开源项目

### CLIProxyAPI（推荐）

GitHub 项目：

```
https://github.com/router-for-me/CLIProxyAPI
```

**功能**：

- 包装 ChatGPT Codex、Claude Code、Gemini CLI 等
- 转换为 OpenAI 兼容的 API
- 支持通过 OAuth 使用你的 Business 订阅

**支持的模型**：

- GPT-5 系列
- GPT-5.2-Codex
- Claude Code
- Gemini 2.5 Pro
- Qwen Code

## 配置步骤

### 第 1 步：安装 CLIProxyAPI

```bash
# 克隆项目
git clone https://github.com/router-for-me/CLIProxyAPI.git
cd CLIProxyAPI

# 安装依赖
npm install
# 或
pnpm install
```

### 第 2 步：配置 OAuth 认证

```bash
# 运行配置脚本
npm run setup

# 按提示登录你的 ChatGPT Business 账户
# 会自动获取 OAuth token
```

###第 3 步：启动代理服务

```bash
# 启动服务（默认端口 8000）
npm start

# 或指定端口
PORT=8080 npm start
```

### 第 4 步：配置 OpenClaw

```bash
# 设置 API 端点为本地代理
export OPENAI_BASE_URL="http://localhost:8000/v1"
export OPENAI_API_KEY="dummy-key"  # 使用 OAuth，不需要真实 key
echo 'export OPENAI_BASE_URL="http://localhost:8000/v1"' >> ~/.profile
echo 'export OPENAI_API_KEY="dummy-key"' >> ~/.profile

# 配置模型
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2"
pnpm openclaw config set agents.defaults.model.fallbacks '["openai/gpt-5.2-codex"]'

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

## 优势

### 相比购买 API 配额

- ✅ 无需额外付费（使用已有的 Business 订阅）
- ✅ 可以使用 GPT-5 和 Codex 模型
- ✅ 无配额限制（受 Business 订阅限制）

### 相比免费方案

- ✅ 性能更强（GPT-5 > Gemini/MiniMax）
- ✅ 更稳定（官方订阅）
- ✅ 中文能力更好

## 限制

### 技术限制

- ⚠️ 需要运行本地代理服务
- ⚠️ OAuth token 可能过期（需要重新登录）
- ⚠️ 受 Codex 应用的速率限制

### 合规性

- ⚠️ 这是**非官方**的使用方式
- ⚠️ 可能违反 OpenAI 的服务条款
- ⚠️ OpenAI 可能会封禁账户（风险较低但存在）

### 稳定性

- ⚠️ 依赖第三方开源项目
- ⚠️ OpenAI 更新可能导致失效
- ⚠️ 需要维护和更新

## 替代方案对比

### 方案 1: 使用 CLIProxyAPI（你提到的方案）

- 💰 成本: $0（使用已有 Business 订阅）
- ⭐ 性能: GPT-5（最强）
- 🔧 复杂度: 中等（需要运行代理）
- ⚠️ 风险: 可能违反服务条款

### 方案 2: 购买 OpenAI API 配额

- 💰 成本: $20-50/月
- ⭐ 性能: GPT-5（最强）
- 🔧 复杂度: 简单
- ✅ 风险: 无（官方支持）

### 方案 3: MiniMax M2.5（免费）

- 💰 成本: 免费
- ⭐ 性能: 接近 GPT-4
- 🔧 复杂度: 简单
- ✅ 风险: 无

### 方案 4: Google Gemini（免费）

- 💰 成本: 免费
- ⭐ 性能: 接近 GPT-4
- 🔧 复杂度: 简单
- ✅ 风险: 无

## 我的建议

### 如果你想尝试反代方案

1. 先测试 CLIProxyAPI 是否能正常工作
2. 确保理解风险（可能违反服务条款）
3. 准备备用方案（如果被封禁）

### 如果你想稳妥方案

我更推荐：

**方案 A: MiniMax M2.5（最推荐）**

- 免费或超便宜（$0.30/M）
- 性能接近 GPT-4（SWE-Bench 80.2%）
- 完全合规，无风险
- 速度更快（100 tokens/秒）

**方案 B: Google Gemini 2.0 Flash**

- 完全免费
- 官方支持
- 稳定可靠

## 快速配置脚本

### 配置 CLIProxyAPI（反代方案）

```bash
#!/bin/bash
# 文件名：setup-cliproxyapi.sh

echo "==================================="
echo "CLIProxyAPI 配置（使用 Business 订阅）"
echo "==================================="
echo ""

# 检查是否已安装
if [ ! -d "CLIProxyAPI" ]; then
    echo "克隆 CLIProxyAPI..."
    git clone https://github.com/router-for-me/CLIProxyAPI.git
    cd CLIProxyAPI
    npm install
else
    cd CLIProxyAPI
fi

echo ""
echo "启动代理服务..."
echo "请在浏览器中登录你的 ChatGPT Business 账户"
npm start &
PROXY_PID=$!

sleep 5

echo ""
echo "配置 OpenClaw..."
cd /Users/muheng/workspace/openclaw

export OPENAI_BASE_URL="http://localhost:8000/v1"
export OPENAI_API_KEY="dummy-key"
echo 'export OPENAI_BASE_URL="http://localhost:8000/v1"' >> ~/.profile
echo 'export OPENAI_API_KEY="dummy-key"' >> ~/.profile

pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2"
pnpm openclaw config set agents.defaults.model.fallbacks '["openai/gpt-5.2-codex"]'

launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist

echo ""
echo "==================================="
echo "✅ CLIProxyAPI 配置完成！"
echo "==================================="
echo ""
echo "代理服务运行在: http://localhost:8000"
echo "PID: $PROXY_PID"
echo ""
echo "⚠️ 注意："
echo "- 这是非官方方案，可能违反服务条款"
echo "- 需要保持代理服务运行"
echo "- OAuth token 可能过期，需要重新登录"
echo ""
echo "请在飞书中测试机器人"
```

## 总结

你说的方法确实存在，而且有人在用。但我个人建议：

1. **如果你想尝试**：可以测试 CLIProxyAPI，但要理解风险
2. **如果你想稳妥**：用 MiniMax M2.5 或 Google Gemini，免费且合规
3. **如果你想最强**：购买 OpenAI API 配额，官方支持

你想试哪个方案？我可以帮你配置。
