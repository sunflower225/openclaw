# OpenClaw 飞书集成指南

本指南将帮助你在 macOS 上安装 OpenClaw 并集成到飞书中。

## 前置要求

- ✅ Node.js 22+ (已安装: v22.19.0)
- ✅ pnpm (已安装: 10.23.0)
- 飞书企业账号（用于创建机器人应用）
- AI 模型 API 密钥（Anthropic Claude 或 OpenAI）

## 第一步：安装 OpenClaw

### 1.1 安装依赖和构建项目

项目已经完成依赖安装和构建。如果需要重新构建：

```bash
cd /Users/muheng/workspace/openclaw
pnpm install
pnpm build
```

### 1.2 安装飞书插件

```bash
# 从本地安装飞书插件
pnpm openclaw plugins install ./extensions/feishu
```

### 1.3 配置 AI 模型

你需要至少一个 AI 模型的 API 密钥。推荐使用 Anthropic Claude：

```bash
# 设置环境变量（临时）
export ANTHROPIC_API_KEY="sk-ant-你的密钥"

# 或者设置 OpenAI
export OPENAI_API_KEY="sk-你的密钥"
```

如果想永久保存，可以添加到 `~/.zshrc` 或 `~/.profile`。

## 第二步：创建飞书机器人应用

### 2.1 访问飞书开放平台

1. 访问 [飞书开放平台](https://open.feishu.cn/app)
2. 登录你的飞书企业账号

### 2.2 创建企业自建应用

1. 点击「创建企业自建应用」
2. 填写应用名称（例如：AI 助手）
3. 填写应用描述
4. 选择应用图标
5. 点击「创建」

### 2.3 获取应用凭证

在「凭证与基础信息」页面，复制：

- **App ID**（格式：`cli_xxx`）
- **App Secret**（点击查看并复制）

⚠️ **重要**：App Secret 请妥善保管，不要泄露。

### 2.4 配置应用权限

1. 进入「权限管理」页面
2. 点击「批量导入」
3. 粘贴以下 JSON 配置：

```json
{
  "scopes": {
    "tenant": [
      "aily:file:read",
      "aily:file:write",
      "application:application.app_message_stats.overview:readonly",
      "application:application:self_manage",
      "application:bot.menu:write",
      "contact:user.employee_id:readonly",
      "corehr:file:download",
      "event:ip_list",
      "im:chat.access_event.bot_p2p_chat:read",
      "im:chat.members:bot_access",
      "im:message",
      "im:message.group_at_msg:readonly",
      "im:message.p2p_msg:readonly",
      "im:message:readonly",
      "im:message:send_as_bot",
      "im:resource"
    ],
    "user": [
      "aily:file:read",
      "aily:file:write",
      "im:chat.access_event.bot_p2p_chat:read"
    ]
  }
}
```

4. 点击「确定」

### 2.5 启用机器人能力

1. 进入「应用能力」→「机器人」
2. 点击「启用机器人」
3. 设置机器人名称（例如：AI 助手）

### 2.6 配置事件订阅（稍后配置）

⚠️ **注意**：这一步需要在 OpenClaw Gateway 启动后再配置。

## 第三步：配置 OpenClaw

### 3.1 使用向导配置（推荐）

```bash
pnpm openclaw channels add
```

选择 **Feishu**，然后输入：

- App ID: `cli_xxx`（你的应用 ID）
- App Secret: `xxx`（你的应用密钥）

### 3.2 或者手动编辑配置文件

创建或编辑 `~/.openclaw/openclaw.json`：

```json
{
  "agent": {
    "model": "anthropic/claude-opus-4-6"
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

## 第四步：启动 Gateway 并完成飞书配置

### 4.1 启动 Gateway

```bash
pnpm openclaw gateway
```

或者在后台运行：

```bash
pnpm openclaw gateway &
```

### 4.2 完成飞书事件订阅配置

现在回到飞书开放平台：

1. 进入「事件订阅」页面
2. 选择「使用长连接接收事件」（WebSocket）
3. 添加事件：`im.message.receive_v1`
4. 点击「保存」

⚠️ 如果 Gateway 没有运行，长连接设置可能无法保存。

### 4.3 发布应用

1. 进入「版本管理与发布」
2. 创建版本
3. 提交审核并发布
4. 等待管理员审批（企业自建应用通常会自动通过）

## 第五步：测试机器人

### 5.1 在飞书中找到你的机器人

1. 打开飞书客户端
2. 搜索你的机器人名称
3. 发送一条测试消息

### 5.2 批准配对

默认情况下，机器人会回复一个配对码。在终端中批准：

```bash
pnpm openclaw pairing approve feishu <配对码>
```

### 5.3 开始对话

配对成功后，你就可以正常与机器人对话了！

## 常用命令

### Gateway 管理

```bash
# 查看状态
pnpm openclaw gateway status

# 启动
pnpm openclaw gateway

# 停止
pnpm openclaw gateway stop

# 重启
pnpm openclaw gateway restart

# 查看日志
pnpm openclaw logs --follow
```

### 配对管理

```bash
# 查看配对请求
pnpm openclaw pairing list feishu

# 批准配对
pnpm openclaw pairing approve feishu <配对码>

# 拒绝配对
pnpm openclaw pairing reject feishu <配对码>
```

### 聊天命令

在飞书中可以使用以下命令：

- `/status` - 查看机器人状态
- `/reset` - 重置会话
- `/model` - 查看/切换模型
- `/think <level>` - 设置思考级别（off/minimal/low/medium/high/xhigh）

## 群聊配置

### 默认行为

- 需要 @机器人 才会响应
- 所有群聊默认开放

### 配置特定群聊

编辑 `~/.openclaw/openclaw.json`：

```json
{
  "channels": {
    "feishu": {
      "groups": {
        "oc_群聊ID": {
          "requireMention": false // 不需要 @机器人
        }
      }
    }
  }
}
```

### 获取群聊 ID

1. 启动 Gateway
2. 在群聊中 @机器人
3. 查看日志：`pnpm openclaw logs --follow`
4. 找到 `chat_id`（格式：`oc_xxx`）

## 故障排查

### 机器人不响应

1. 确认应用已发布并审批通过
2. 确认事件订阅包含 `im.message.receive_v1`
3. 确认长连接已启用
4. 确认应用权限完整
5. 确认 Gateway 正在运行：`pnpm openclaw gateway status`
6. 查看日志：`pnpm openclaw logs --follow`

### 群聊中不响应

1. 确认机器人已加入群聊
2. 确认已 @机器人（默认行为）
3. 确认 `groupPolicy` 不是 `"disabled"`
4. 查看日志排查问题

### App Secret 泄露

1. 在飞书开放平台重置 App Secret
2. 更新配置文件中的 App Secret
3. 重启 Gateway

## 高级配置

### 多账号配置

```json
{
  "channels": {
    "feishu": {
      "accounts": {
        "main": {
          "appId": "cli_xxx",
          "appSecret": "xxx",
          "botName": "主机器人"
        },
        "backup": {
          "appId": "cli_yyy",
          "appSecret": "yyy",
          "botName": "备用机器人",
          "enabled": false
        }
      }
    }
  }
}
```

### 流式输出

飞书支持通过交互式卡片实现流式回复：

```json
{
  "channels": {
    "feishu": {
      "streaming": true, // 启用流式卡片输出（默认 true）
      "blockStreaming": true // 启用块级流式（默认 true）
    }
  }
}
```

设置 `streaming: false` 会等待完整回复后再发送。

## 安全建议

1. 不要将 App Secret 提交到代码仓库
2. 使用环境变量或配置文件存储敏感信息
3. 定期轮换 API 密钥
4. 使用 `dmPolicy: "pairing"` 或 `"allowlist"` 限制访问
5. 在生产环境中使用 systemd 或 launchd 管理 Gateway

## 下一步

- 阅读完整文档：[docs/channels/feishu.md](docs/channels/feishu.md)
- 探索更多功能：[https://docs.openclaw.ai](https://docs.openclaw.ai)
- 加入社区：[Discord](https://discord.gg/clawd)

## 获取帮助

如果遇到问题：

1. 查看日志：`pnpm openclaw logs --follow`
2. 运行诊断：`pnpm openclaw doctor`
3. 查看文档：`docs/channels/feishu.md`
4. 提交 Issue：[GitHub Issues](https://github.com/openclaw/openclaw/issues)

祝你使用愉快！🦞
