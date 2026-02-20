# 切换到 OpenAI GPT-5.2 Codex 模型

## 配置完成 ✅

已成功从 Google Antigravity 切换到 OpenAI GPT-5.2 Codex 模型。

## 你的 API Key 可用模型

你的 ChatGPT Business 订阅支持以下 GPT-5 系列模型：

### GPT-5.2 系列（最新）

- `gpt-5.2` - 标准版
- `gpt-5.2-codex` - **代码专用版（当前使用）**
- `gpt-5.2-pro` - 专业版
- `gpt-5.2-chat-latest` - 聊天最新版

### GPT-5.1 系列

- `gpt-5.1` - 标准版
- `gpt-5.1-codex` - 代码版
- `gpt-5.1-codex-max` - 代码增强版
- `gpt-5.1-codex-mini` - 代码轻量版

### GPT-5 系列

- `gpt-5` - 标准版
- `gpt-5-codex` - 代码版
- `gpt-5-pro` - 专业版
- `gpt-5-mini` - 轻量版
- `gpt-5-nano` - 超轻量版

### O3 推理模型

- `o3` - 深度推理
- `o3-mini` - 轻量推理

### GPT-4 系列（仍可用）

- `gpt-4.1` - 最新 GPT-4
- `gpt-4o` - GPT-4 Omni

## 当前配置

### 模型配置

- **主模型**: `openai/gpt-5.2-codex` (专为代码任务优化)
- **备用模型**:
  1. `openai/gpt-5.2` (标准版)
  2. `openai/gpt-5.2-pro` (专业版)
  3. `openai/o3-mini` (推理模型)

### API 密钥

- 环境变量: `OPENAI_API_KEY`
- 保存位置: `~/.profile`
- 状态: ✅ 已验证，可访问所有模型

### 插件状态

- Google Antigravity: 已禁用
- Feishu: ✅ 运行中

### Gateway 状态

- 状态: ✅ 运行正常
- PID: 查看 `launchctl list | grep openclaw`
- 日志: `/tmp/openclaw/openclaw-*.log`

## 测试

在飞书中向"小龙虾🦞"发送消息测试：

```
你好，现在用的是什么模型？
```

机器人应该会回复它正在使用 OpenAI GPT-5.2 Codex 模型。

## 为什么选择 GPT-5.2 Codex？

1. **代码优化**: Codex 版本专门针对代码生成和理解进行优化
2. **最新版本**: 5.2 是当前最新的 GPT-5 版本（2025-12-11）
3. **稳定性**: 比 Google Antigravity 更稳定
4. **Business 支持**: 你的订阅包含无限使用

## 切换到其他模型

如果想切换到其他模型：

### 切换到标准 GPT-5.2

```bash
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2"
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### 切换到 GPT-5.2 Pro（更强大）

```bash
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2-pro"
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### 切换到 O3（深度推理）

```bash
pnpm openclaw config set agents.defaults.model.primary "openai/o3"
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

## 关于 GPT-4o

GPT-4o 并没有停用，但 GPT-5 系列是更新、更强大的模型。你的 Business 订阅包含：

- ✅ GPT-5 消息无限畅用
- ✅ 生成图像、视频、幻灯片等
- ✅ 所有高级功能

## 配置文件位置

- 主配置: `~/.openclaw/openclaw.json`
- 环境变量: `~/.profile`
- Gateway 服务: `~/Library/LaunchAgents/ai.openclaw.gateway.plist`
- 日志: `/tmp/openclaw/openclaw-*.log`

## 注意事项

- ✅ API key 已验证，配额正常
- ✅ 可访问所有 GPT-5 系列模型
- ✅ Business 订阅提供更高速率限制
- ✅ 备用模型会在主模型失败时自动启用

## 问题排查

如果遇到问题：

1. 查看日志：

```bash
tail -100 /tmp/openclaw/openclaw-*.log
```

2. 检查 Gateway 状态：

```bash
pnpm openclaw channels status --probe
```

3. 测试 API 连接：

```bash
./test-openai-models.sh
```

4. 重启 Gateway：

```bash
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```
