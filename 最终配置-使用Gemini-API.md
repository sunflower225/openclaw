# ✅ 最终配置完成 - 使用 Gemini API

## 当前状态

### 配置信息

- ✅ 主模型：`gemini/gemini-1.5-flash-latest`
- ✅ 备用模型：`gemini/gemini-1.5-pro-latest`
- ✅ Gemini API Key：已配置在 Gateway plist
- ✅ Gateway：运行正常（RPC probe: ok）
- ✅ 飞书机器人：小龙虾🦞

### 为什么切换到 Gemini API

1. **Google Antigravity 配额用完**：需要等待 119 小时（约 5 天）才能重置
2. **Gemini API 免费且稳定**：每分钟 15 次请求，每天 1500 次
3. **性能优秀**：Gemini 1.5 Flash 速度快，质量高

## 测试步骤

### 1. 在飞书中测试

1. 打开飞书客户端
2. 搜索「小龙虾🦞」机器人
3. 发送测试消息：
   ```
   你好！请用中文介绍一下你自己。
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

# 查看可用模型
pnpm openclaw models list | grep gemini

# 切换模型
pnpm openclaw config set agents.defaults.model.primary "gemini/gemini-1.5-pro-latest"
```

### Gateway 管理

```bash
# 查看状态
pnpm openclaw gateway status

# 重启
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist

# 查看日志
pnpm openclaw logs --follow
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

## Gemini 模型说明

### Gemini 1.5 Flash（当前使用）

- 速度：非常快
- 质量：优秀
- 成本：免费
- 适用：日常对话、代码生成、文档编写

### Gemini 1.5 Pro（备用）

- 速度：快
- 质量：更强
- 成本：免费
- 适用：复杂任务、深度分析

## 免费配额

### Gemini API 免费额度

- ✅ 每分钟 15 次请求
- ✅ 每天 1500 次请求
- ✅ 完全免费，无需信用卡

### 如果超出配额

1. **等待配额重置**（每分钟/每天重置）
2. **创建多个 API key**（使用不同 Google 账号）
3. **升级到付费版**（按使用量计费，非常便宜）

## 配置文件位置

- 主配置：`~/.openclaw/openclaw.json`
- Gateway plist：`~/Library/LaunchAgents/ai.openclaw.gateway.plist`
- 环境变量：`~/.profile`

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
   cat ~/Library/LaunchAgents/ai.openclaw.gateway.plist | grep -A 1 "GEMINI_API_KEY"
   ```

### 问题 2：API 错误（403 或 429）

**可能原因**：

- 403: API key 无效或过期
- 429: 超出配额限制

**解决方案**：

1. 验证 API key：访问 https://aistudio.google.com/apikey
2. 等待配额重置
3. 或创建新的 API key

### 问题 3：模型显示 "missing"

**可能原因**：Gateway 没有读取到 GEMINI_API_KEY 环境变量

**解决方案**：

1. 检查 plist 文件：

   ```bash
   cat ~/Library/LaunchAgents/ai.openclaw.gateway.plist | grep -A 1 "GEMINI_API_KEY"
   ```

2. 如果没有，手动添加：

   ```bash
   # 编辑 plist 文件，在 EnvironmentVariables 部分添加：
   <key>GEMINI_API_KEY</key>
   <string>AIzaSyDUSrzltiXg01YOF9FxZrONhFYBnPWb2EA</string>
   ```

3. 重启 Gateway：
   ```bash
   launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
   launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
   ```

## 与其他方案对比

| 方案                           | 成本      | 性能       | 配置难度 | 稳定性 | 当前状态    |
| ------------------------------ | --------- | ---------- | -------- | ------ | ----------- |
| Gemini API                     | 免费      | ⭐⭐⭐⭐   | 简单     | 高     | ✅ 当前使用 |
| Google Antigravity             | 免费      | ⭐⭐⭐⭐   | 中等     | 高     | ❌ 配额用完 |
| ChatGPT Business (Codex OAuth) | $39/月    | ⭐⭐⭐⭐⭐ | 复杂     | 中     | ❌ 配置失败 |
| OpenAI API                     | $20-50/月 | ⭐⭐⭐⭐⭐ | 简单     | 高     | 未配置      |

## 下一步优化（可选）

### 1. 监控使用量

访问 https://aistudio.google.com/apikey 查看 API 使用统计。

### 2. 配置模型参数

编辑 `~/.openclaw/openclaw.json`，添加：

```json
{
  "agents": {
    "defaults": {
      "model": {
        "primary": "gemini/gemini-1.5-flash-latest",
        "options": {
          "temperature": 0.7,
          "maxTokens": 8192
        }
      }
    }
  }
}
```

### 3. 添加更多备用模型

```bash
pnpm openclaw config set agents.defaults.model.fallbacks '["gemini/gemini-1.5-pro-latest", "gemini/gemini-1.5-flash-8b-latest"]'
```

---

## 🎉 恭喜！

你已经成功配置了：

1. ✅ OpenClaw + 飞书集成
2. ✅ Google Gemini 1.5 Flash（免费）
3. ✅ 完整的 AI 助手系统

**现在可以在飞书中与「小龙虾🦞」机器人对话了！** 🦞✨

如果遇到任何问题，查看日志或参考故障排除部分。

享受你的免费 AI 助手吧！
