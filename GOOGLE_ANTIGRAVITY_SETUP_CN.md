# 使用 Google Antigravity 免费模型指南

Google Antigravity 是 Google Cloud Code Assist 的一部分，提供了对多个 AI 模型的访问，包括 Claude 和 Gemini 模型。通过 OAuth 认证，你可以使用 Google Cloud 的免费配额。

## 什么是 Google Antigravity？

Google Antigravity 是 Google Cloud 提供的 AI 服务，它允许你通过 OAuth 认证访问：

- **Claude 模型**（Anthropic 的模型，通过 Google Cloud 提供）
- **Gemini 模型**（Google 自己的模型）

优势：

- ✅ 使用 Google Cloud 账号认证（OAuth）
- ✅ 可能有免费配额（取决于 Google Cloud 项目设置）
- ✅ 无需单独的 API 密钥
- ✅ 支持多种先进模型

## 前置要求

1. **Google Cloud 账号**
   - 访问 [Google Cloud Console](https://console.cloud.google.com/)
   - 创建或选择一个项目

2. **启用必要的 API**
   - 在 Google Cloud Console 中启用 "Gemini for Google Cloud"
   - 确保项目有足够的配额

3. **OpenClaw 已安装**
   - 参考 `FEISHU_SETUP_CN.md` 完成基础安装

## 第一步：启用 Google Antigravity 插件

Google Antigravity 插件是 OpenClaw 的内置插件，默认是禁用的。

### 1.1 启用插件

```bash
pnpm openclaw plugins enable google-antigravity-auth
```

### 1.2 验证插件已启用

```bash
pnpm openclaw plugins list
```

你应该看到 `google-antigravity-auth` 在列表中，状态为 `enabled`。

### 1.3 重启 Gateway（如果正在运行）

```bash
pnpm openclaw gateway restart
```

## 第二步：OAuth 认证

### 2.1 登录 Google Antigravity

```bash
pnpm openclaw models auth login --provider google-antigravity --set-default
```

这个命令会：

1. 打开浏览器进行 Google OAuth 认证
2. 要求你授权 OpenClaw 访问 Google Cloud
3. 保存认证凭证到本地

### 2.2 验证认证状态

```bash
pnpm openclaw models auth list
```

你应该看到 `google-antigravity` 提供商已认证。

## 第三步：配置模型

### 3.1 查看可用模型

```bash
pnpm openclaw models list
```

### 3.2 配置默认模型

编辑 `~/.openclaw/openclaw.json`，设置 Google Antigravity 模型：

```json
{
  "agent": {
    "model": "google-antigravity/gemini-3-flash"
  },
  "channels": {
    "feishu": {
      "enabled": true,
      "dmPolicy": "pairing",
      "accounts": {
        "main": {
          "appId": "cli_你的应用ID",
          "appSecret": "你的应用密钥",
          "botName": "AI 助手"
        }
      }
    }
  }
}
```

## 可用的 Google Antigravity 模型

### Gemini 模型（Google 原生）

推荐使用 Gemini 3 系列，这些是最新的模型：

| 模型 ID                                     | 说明                   | 推荐用途           |
| ------------------------------------------- | ---------------------- | ------------------ |
| `google-antigravity/gemini-3-flash`         | Gemini 3 Flash（快速） | 日常对话、快速响应 |
| `google-antigravity/gemini-3-pro`           | Gemini 3 Pro（标准）   | 平衡性能和质量     |
| `google-antigravity/gemini-3-pro-high`      | Gemini 3 Pro High      | 高质量输出         |
| `google-antigravity/gemini-3-flash-preview` | Gemini 3 Flash 预览版  | 测试新功能         |
| `google-antigravity/gemini-3-pro-preview`   | Gemini 3 Pro 预览版    | 测试新功能         |

### Claude 模型（通过 Google Cloud）

如果你想使用 Claude 模型但没有 Anthropic API 密钥：

| 模型 ID                                         | 说明                          | 推荐用途       |
| ----------------------------------------------- | ----------------------------- | -------------- |
| `google-antigravity/claude-opus-4-6`            | Claude Opus 4.6               | 最强大的模型   |
| `google-antigravity/claude-opus-4-6-thinking`   | Claude Opus 4.6（思考模式）   | 复杂推理任务   |
| `google-antigravity/claude-sonnet-4-5`          | Claude Sonnet 4.5             | 平衡性能       |
| `google-antigravity/claude-sonnet-4-5-thinking` | Claude Sonnet 4.5（思考模式） | 中等复杂度推理 |

## 配置示例

### 示例 1：使用 Gemini Flash（推荐免费用户）

```json
{
  "agent": {
    "model": "google-antigravity/gemini-3-flash"
  }
}
```

### 示例 2：使用 Claude Opus（高级功能）

```json
{
  "agent": {
    "model": "google-antigravity/claude-opus-4-6"
  }
}
```

### 示例 3：配置模型回退（推荐）

如果主模型失败，自动切换到备用模型：

```json
{
  "agent": {
    "model": "google-antigravity/gemini-3-flash",
    "fallbacks": [
      "google-antigravity/gemini-3-pro",
      "google-antigravity/claude-sonnet-4-5"
    ]
  }
}
```

### 示例 4：为不同频道配置不同模型

```json
{
  "agents": {
    "defaults": {
      "model": "google-antigravity/gemini-3-flash"
    }
  },
  "bindings": [
    {
      "agentId": "main",
      "match": {
        "channel": "feishu",
        "peer": { "kind": "direct" }
      }
    }
  ]
}
```

## 第四步：测试配置

### 4.1 启动 Gateway

```bash
pnpm openclaw gateway
```

### 4.2 测试模型

在飞书中向机器人发送消息，它应该使用 Google Antigravity 模型回复。

### 4.3 查看当前模型

在飞书中发送：

```
/status
```

应该显示当前使用的模型，例如：`google-antigravity/gemini-3-flash`

### 4.4 切换模型（临时）

在飞书中发送：

```
/model google-antigravity/claude-opus-4-6
```

## 高级配置

### 配置工具策略

Google Antigravity 可能对某些工具有限制。你可以为它配置特定的工具策略：

```json
{
  "agents": {
    "defaults": {
      "model": "google-antigravity/gemini-3-flash",
      "tools": {
        "profile": "coding",
        "byProvider": {
          "google-antigravity": {
            "profile": "minimal"
          }
        }
      }
    }
  }
}
```

### 配置多个认证配置文件

如果你有多个 Google Cloud 项目：

```bash
# 添加第二个配置文件
pnpm openclaw models auth login --provider google-antigravity --profile project2

# 列出所有配置文件
pnpm openclaw models auth list

# 切换默认配置文件
pnpm openclaw models auth set-default --provider google-antigravity --profile project2
```

## 常见问题

### Q: Google Antigravity 是免费的吗？

A: Google Antigravity 使用 Google Cloud 项目配额。具体费用取决于：

- 你的 Google Cloud 项目设置
- 使用的模型类型
- 请求量

建议：

- 查看 [Google Cloud Pricing](https://cloud.google.com/pricing)
- 在 Google Cloud Console 中设置预算提醒
- 优先使用 Gemini Flash 模型（通常更便宜）

### Q: 认证失败怎么办？

```bash
# 1. 检查认证状态
pnpm openclaw models auth list

# 2. 重新登录
pnpm openclaw models auth login --provider google-antigravity --set-default

# 3. 检查 Google Cloud 项目
# 确保在 Google Cloud Console 中启用了必要的 API
```

### Q: 请求失败，提示配额不足

1. 访问 [Google Cloud Console](https://console.cloud.google.com/)
2. 检查项目配额和限制
3. 考虑升级到付费计划或请求增加配额
4. 切换到更轻量的模型（如 `gemini-3-flash`）

### Q: 如何查看使用情况？

```bash
# 查看会话状态（包括使用统计）
pnpm openclaw sessions list

# 在飞书中查看
/status
/usage full
```

### Q: 思考模式（thinking）是什么？

带 `-thinking` 后缀的模型会在回复前进行"思考"，显示推理过程：

- 更适合复杂问题
- 响应时间可能更长
- 可能消耗更多配额

启用/禁用思考模式：

```
/think high    # 启用高级思考
/think off     # 禁用思考
```

## 故障排查

### 问题：OAuth 认证失败

```bash
# 清除旧的认证
rm -rf ~/.openclaw/credentials/google-antigravity*

# 重新认证
pnpm openclaw models auth login --provider google-antigravity --set-default
```

### 问题：模型请求被拒绝

1. 检查 Google Cloud Console 中的 API 状态
2. 确认项目有足够的配额
3. 查看日志：`pnpm openclaw logs --follow`
4. 尝试切换到其他模型

### 问题：思考块签名错误

如果看到 "thinking signature required" 错误：

```bash
# 在飞书中重置会话
/reset

# 或者禁用思考模式
/think off
```

## 与其他模型提供商对比

| 提供商             | 认证方式 | 费用              | 模型选择        |
| ------------------ | -------- | ----------------- | --------------- |
| Google Antigravity | OAuth    | Google Cloud 配额 | Gemini + Claude |
| Anthropic          | API Key  | 按使用付费        | Claude 系列     |
| OpenAI             | API Key  | 按使用付费        | GPT 系列        |
| Google Gemini API  | API Key  | 有免费层          | Gemini 系列     |

## 推荐配置（免费用户）

如果你想最大化免费使用：

```json
{
  "agent": {
    "model": "google-antigravity/gemini-3-flash",
    "fallbacks": ["google-antigravity/gemini-3-pro"]
  },
  "channels": {
    "feishu": {
      "enabled": true,
      "dmPolicy": "pairing",
      "streaming": true,
      "accounts": {
        "main": {
          "appId": "cli_你的应用ID",
          "appSecret": "你的应用密钥",
          "botName": "AI 助手"
        }
      }
    }
  }
}
```

## 下一步

1. 阅读完整的模型配置文档：`docs/gateway/configuration-reference.md`
2. 了解工具策略：`docs/gateway/sandbox-vs-tool-policy-vs-elevated.md`
3. 探索其他模型提供商：`pnpm openclaw models auth --help`

## 获取帮助

- 查看日志：`pnpm openclaw logs --follow`
- 运行诊断：`pnpm openclaw doctor`
- 查看模型状态：`pnpm openclaw models list`
- 提交 Issue：[GitHub Issues](https://github.com/openclaw/openclaw/issues)

祝你使用愉快！🦞
