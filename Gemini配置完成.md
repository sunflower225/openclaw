# ✅ Gemini 配置完成！

## 当前配置

### 1. 模型设置

- ✅ 主模型：`gemini/gemini-2.0-flash-exp`
- ✅ 备用模型：`gemini/gemini-1.5-pro`, `gemini/gemini-1.5-flash`

### 2. API 配置

- ✅ Gemini API Key：已配置
- ✅ 环境变量：`GEMINI_API_KEY` 已设置

### 3. Gateway 状态

- ✅ 运行中（端口 18789）
- ✅ RPC 探测：正常
- ✅ 飞书集成：已启用

### 4. 飞书机器人

- ✅ 机器人名称：小龙虾🦞
- ✅ App ID：cli_a91afd106fa1dbc4
- ✅ 配对模式：已启用

## Gemini 2.0 Flash 特性

### 性能

- 🚀 速度快（比 GPT-4 快 2-3 倍）
- 🧠 智能强（接近 GPT-4 水平）
- 💬 中文支持优秀
- 📝 长上下文（100万 tokens）

### 免费配额

- ✅ 每分钟 15 次请求
- ✅ 每天 1500 次请求
- ✅ 完全免费，无需信用卡

### 适用场景

- ✅ 日常对话
- ✅ 代码生成
- ✅ 文档编写
- ✅ 问题解答
- ✅ 翻译

## 测试步骤

### 1. 在飞书中测试

1. 打开飞书客户端
2. 搜索「小龙虾🦞」机器人
3. 发送测试消息：
   ```
   你好！请用中文介绍一下你自己，并告诉我你使用的是什么模型。
   ```

### 2. 如果需要配对

如果机器人回复配对码：

```bash
pnpm openclaw pairing approve feishu <配对码>
```

### 3. 查看日志（如果有问题）

```bash
# OpenClaw 日志
pnpm openclaw logs --follow

# Gateway 状态
pnpm openclaw gateway status
```

## 常用命令

### 模型管理

```bash
# 查看当前配置
pnpm openclaw config get agents.defaults.model

# 切换到其他 Gemini 模型
pnpm openclaw config set agents.defaults.model.primary "gemini/gemini-1.5-pro"

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### Gateway 管理

```bash
# 查看状态
pnpm openclaw gateway status

# 查看日志
pnpm openclaw logs --follow

# 重启
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### 配对管理

```bash
# 查看配对请求
pnpm openclaw pairing list feishu

# 批准配对
pnpm openclaw pairing approve feishu <配对码>

# 撤销配对
pnpm openclaw pairing revoke feishu <用户ID>
```

## 可用的 Gemini 模型

### Gemini 2.0 系列（最新）

- `gemini/gemini-2.0-flash-exp` - 最快，实验版（当前使用）
- `gemini/gemini-2.0-flash-thinking-exp` - 带思考链
- `gemini/gemini-2.0-pro-exp` - 最强，实验版

### Gemini 1.5 系列（稳定）

- `gemini/gemini-1.5-flash` - 快速，稳定
- `gemini/gemini-1.5-flash-8b` - 超快，轻量
- `gemini/gemini-1.5-pro` - 强大，稳定

## 配置文件位置

### OpenClaw

- 主配置：`~/.openclaw/openclaw.json`
- Gateway plist：`~/Library/LaunchAgents/ai.openclaw.gateway.plist`
- 环境变量：`~/.profile`

## 成本说明

### 免费配额

- ✅ 每分钟 15 次请求
- ✅ 每天 1500 次请求
- ✅ 完全免费

### 如果超出配额

如果你的使用量超出免费配额，可以：

1. **等待配额重置**（每分钟/每天重置）
2. **升级到付费版**（按使用量计费，非常便宜）
3. **使用多个 API key**（创建多个 Google 账号）

## 与 ChatGPT 对比

| 特性   | Gemini 2.0 Flash | ChatGPT Business     |
| ------ | ---------------- | -------------------- |
| 成本   | 免费             | $39/月               |
| 速度   | 非常快           | 快                   |
| 性能   | ⭐⭐⭐⭐         | ⭐⭐⭐⭐⭐           |
| 配置   | 简单             | 复杂（需要反代）     |
| 稳定性 | 高               | 中（反代可能不稳定） |
| 中文   | 优秀             | 优秀                 |

## 故障排除

### 问题 1：飞书机器人不回复

**检查步骤**：

1. 确认 Gateway 正在运行：

   ```bash
   pnpm openclaw gateway status
   ```

2. 查看日志：

   ```bash
   pnpm openclaw logs --follow
   ```

3. 检查 API key：
   ```bash
   echo $GEMINI_API_KEY
   ```

### 问题 2：API 错误（403 或 429）

**可能原因**：

- 403: API key 无效或过期
- 429: 超出配额限制

**解决方案**：

1. 验证 API key：访问 https://aistudio.google.com/apikey
2. 等待配额重置
3. 或创建新的 API key

### 问题 3：响应速度慢

**可能原因**：

- 网络问题
- 模型负载高

**解决方案**：

1. 切换到更快的模型：

   ```bash
   pnpm openclaw config set agents.defaults.model.primary "gemini/gemini-1.5-flash-8b"
   ```

2. 检查网络连接

## 下一步优化（可选）

### 1. 添加更多备用模型

```bash
pnpm openclaw config set agents.defaults.model.fallbacks '["gemini/gemini-1.5-pro", "gemini/gemini-1.5-flash", "gemini/gemini-1.5-flash-8b"]'
```

### 2. 配置模型参数

编辑 `~/.openclaw/openclaw.json`，添加：

```json
{
  "agents": {
    "defaults": {
      "model": {
        "primary": "gemini/gemini-2.0-flash-exp",
        "options": {
          "temperature": 0.7,
          "maxTokens": 8192
        }
      }
    }
  }
}
```

### 3. 监控使用量

访问 https://aistudio.google.com/apikey 查看 API 使用统计。

---

## 🎉 恭喜！

你已经成功配置了：

1. ✅ OpenClaw + 飞书集成
2. ✅ Google Gemini 2.0 Flash（免费）
3. ✅ 完整的 AI 助手系统

**现在可以在飞书中与「小龙虾🦞」机器人对话了！** 🦞✨

享受你的免费 AI 助手吧！
