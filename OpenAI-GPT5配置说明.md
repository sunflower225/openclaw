# OpenAI GPT-5.2 配置说明

## ✅ 当前配置

### 模型设置

- **主模型**: `openai/gpt-5.2` (GPT-5.2 标准版)
- **备用模型**:
  1. `openai/gpt-5.2-pro` (专业版)
  2. `openai/o3-mini` (推理模型)

### 使用场景

- **日常对话**: 使用 `gpt-5.2` 标准版
- **编程任务**: 在飞书中说"帮我写代码"或"编程问题"时，可以手动切换到 `gpt-5.2-codex`
- **复杂推理**: 备用模型会在主模型失败时自动启用

## 如何在编码时使用 Codex

### 方法 1: 在消息中明确说明

在飞书中发送消息时，明确提到"代码"、"编程"、"写代码"等关键词，例如：

```
帮我用 Python 写一个快速排序算法
```

### 方法 2: 临时切换模型

如果需要大量编码工作，可以临时切换主模型：

```bash
# 切换到 Codex
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2-codex"
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist

# 完成后切换回标准版
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2"
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

### 方法 3: 创建快捷脚本

创建两个脚本方便切换：

**切换到 Codex (`switch-to-codex.sh`)**:

```bash
#!/bin/bash
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2-codex"
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
echo "✅ 已切换到 GPT-5.2 Codex (代码模式)"
```

**切换回标准版 (`switch-to-standard.sh`)**:

```bash
#!/bin/bash
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2"
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
echo "✅ 已切换到 GPT-5.2 标准版"
```

使用方法：

```bash
chmod +x switch-to-codex.sh switch-to-standard.sh
./switch-to-codex.sh    # 切换到代码模式
./switch-to-standard.sh # 切换回标准模式
```

## 可用的 GPT-5 模型

你的 API key 支持以下模型：

### 通用对话

- `gpt-5.2` - 标准版（当前使用）
- `gpt-5.2-pro` - 专业版（备用）
- `gpt-5.2-chat-latest` - 聊天最新版

### 代码专用

- `gpt-5.2-codex` - 代码优化版
- `gpt-5.1-codex` - 上一代代码版
- `gpt-5.1-codex-max` - 代码增强版
- `gpt-5-codex` - 基础代码版

### 推理模型

- `o3` - 深度推理
- `o3-mini` - 轻量推理（备用）

### 其他版本

- `gpt-5.1` - 上一代标准版
- `gpt-5` - 基础版
- `gpt-5-pro` - 基础专业版

## 配置文件

当前配置保存在 `~/.openclaw/openclaw.json`:

```json
{
  "agents": {
    "defaults": {
      "model": {
        "primary": "openai/gpt-5.2",
        "fallbacks": ["openai/gpt-5.2-pro", "openai/o3-mini"]
      }
    }
  }
}
```

## API 密钥

- 环境变量: `OPENAI_API_KEY`
- 保存位置: `~/.profile`
- 状态: ✅ 已验证

## Gateway 状态

- 服务: `~/Library/LaunchAgents/ai.openclaw.gateway.plist`
- 状态: ✅ 运行中
- 日志: `/tmp/openclaw/openclaw-*.log`

## 测试

在飞书中向"小龙虾🦞"发送：

```
你好，你现在用的是什么模型？
```

应该回复：`openai/gpt-5.2`

## 常见问题

### Q: 为什么不默认使用 Codex？

A: Codex 专门针对代码优化，但在日常对话中，标准版 `gpt-5.2` 更全面、更适合通用场景。

### Q: Codex 和标准版有什么区别？

A:

- **Codex**: 专门训练用于代码生成、理解和调试
- **标准版**: 平衡的通用能力，适合对话、写作、分析等

### Q: 如何知道当前用的是哪个模型？

A: 在飞书中问机器人"你现在用的是什么模型？"

### Q: 备用模型什么时候启用？

A: 当主模型失败（如速率限制、服务不可用）时，系统会自动尝试备用模型。

## 重启 Gateway

如果修改了配置，需要重启 Gateway：

```bash
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

或使用快捷命令：

```bash
pnpm openclaw gateway restart
```

## 查看日志

```bash
# 查看最新日志
tail -100 /tmp/openclaw/openclaw-*.log

# 实时查看日志
pnpm openclaw logs --follow

# 查看错误日志
tail -100 /tmp/openclaw/openclaw-*.log | grep -i error
```
