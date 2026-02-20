# OpenClaw 飞书机器人快速参考

## 🚀 快速开始

```bash
# 1. 安装飞书插件
pnpm openclaw plugins install ./extensions/feishu

# 2. 配置（选择一种方式）
pnpm openclaw channels add  # 使用向导
# 或者编辑 ~/.openclaw/openclaw.json

# 3. 启动
./start-feishu.sh
# 或者
pnpm openclaw gateway
```

## 📋 常用命令速查

### Gateway 管理

| 命令                            | 说明                 |
| ------------------------------- | -------------------- |
| `pnpm openclaw gateway`         | 启动 Gateway（前台） |
| `pnpm openclaw gateway &`       | 启动 Gateway（后台） |
| `pnpm openclaw gateway status`  | 查看状态             |
| `pnpm openclaw gateway stop`    | 停止 Gateway         |
| `pnpm openclaw gateway restart` | 重启 Gateway         |
| `pnpm openclaw logs --follow`   | 实时查看日志         |
| `pnpm openclaw doctor`          | 运行诊断             |

### 配对管理

| 命令                                        | 说明         |
| ------------------------------------------- | ------------ |
| `pnpm openclaw pairing list feishu`         | 查看配对请求 |
| `pnpm openclaw pairing approve feishu <码>` | 批准配对     |
| `pnpm openclaw pairing reject feishu <码>`  | 拒绝配对     |

### 插件管理

| 命令                                                | 说明           |
| --------------------------------------------------- | -------------- |
| `pnpm openclaw plugins list`                        | 查看已安装插件 |
| `pnpm openclaw plugins install ./extensions/feishu` | 安装飞书插件   |
| `pnpm openclaw plugins uninstall @openclaw/feishu`  | 卸载飞书插件   |

### 频道管理

| 命令                            | 说明         |
| ------------------------------- | ------------ |
| `pnpm openclaw channels add`    | 添加频道     |
| `pnpm openclaw channels list`   | 查看频道列表 |
| `pnpm openclaw channels status` | 查看频道状态 |

## 💬 飞书聊天命令

在飞书中可以使用的命令：

| 命令                       | 说明                  |
| -------------------------- | --------------------- |
| `/status`                  | 查看机器人状态        |
| `/reset`                   | 重置会话              |
| `/new`                     | 新建会话（同 /reset） |
| `/model`                   | 查看/切换模型         |
| `/think <level>`           | 设置思考级别          |
| `/verbose on\|off`         | 开启/关闭详细模式     |
| `/usage off\|tokens\|full` | 设置使用统计显示      |

### 思考级别

- `off` - 关闭
- `minimal` - 最小
- `low` - 低
- `medium` - 中
- `high` - 高
- `xhigh` - 极高

## 📁 重要文件路径

| 路径                        | 说明       |
| --------------------------- | ---------- |
| `~/.openclaw/openclaw.json` | 主配置文件 |
| `~/.openclaw/credentials/`  | 凭证存储   |
| `~/.openclaw/sessions/`     | 会话数据   |
| `~/.openclaw/logs/`         | 日志文件   |
| `~/.openclaw/workspace/`    | 工作空间   |

## 🔧 配置文件结构

```json
{
  "agent": {
    "model": "anthropic/claude-opus-4-6"
  },
  "channels": {
    "feishu": {
      "enabled": true,
      "dmPolicy": "pairing",
      "groupPolicy": "open",
      "accounts": {
        "main": {
          "appId": "cli_xxx",
          "appSecret": "xxx",
          "botName": "AI 助手"
        }
      }
    }
  }
}
```

## 🔐 安全策略

### DM 策略 (dmPolicy)

| 值          | 说明                   |
| ----------- | ---------------------- |
| `pairing`   | 需要配对（默认，推荐） |
| `allowlist` | 仅允许白名单用户       |
| `open`      | 开放给所有人           |
| `disabled`  | 禁用私聊               |

### 群聊策略 (groupPolicy)

| 值          | 说明                 |
| ----------- | -------------------- |
| `open`      | 允许所有群聊（默认） |
| `allowlist` | 仅允许白名单群聊     |
| `disabled`  | 禁用群聊             |

## 🐛 故障排查

### 问题：机器人不响应

```bash
# 1. 检查 Gateway 状态
pnpm openclaw gateway status

# 2. 查看日志
pnpm openclaw logs --follow

# 3. 运行诊断
pnpm openclaw doctor

# 4. 检查配置
cat ~/.openclaw/openclaw.json
```

### 问题：群聊中不响应

1. 确认机器人已加入群聊
2. 确认已 @机器人（默认需要）
3. 检查群聊配置：`requireMention: true`

### 问题：配对失败

```bash
# 查看配对请求
pnpm openclaw pairing list feishu

# 手动批准
pnpm openclaw pairing approve feishu <配对码>
```

## 🤖 模型配置

### 启用 Google Antigravity（免费模型）

```bash
# 1. 启用插件
pnpm openclaw plugins enable google-antigravity-auth

# 2. OAuth 认证
pnpm openclaw models auth login --provider google-antigravity --set-default

# 3. 重启 Gateway
pnpm openclaw gateway restart
```

### 常用模型

| 模型                                 | 说明                        |
| ------------------------------------ | --------------------------- |
| `google-antigravity/gemini-3-flash`  | Gemini Flash（快速，推荐）  |
| `google-antigravity/gemini-3-pro`    | Gemini Pro（标准）          |
| `google-antigravity/claude-opus-4-6` | Claude Opus（强大）         |
| `anthropic/claude-opus-4-6`          | Claude Opus（需要 API Key） |
| `openai/gpt-5.2`                     | GPT-5.2（需要 API Key）     |

### 模型管理命令

| 命令                                                | 说明         |
| --------------------------------------------------- | ------------ |
| `pnpm openclaw models list`                         | 查看可用模型 |
| `pnpm openclaw models auth list`                    | 查看认证状态 |
| `pnpm openclaw models auth login --provider <名称>` | 登录提供商   |

## 🌐 环境变量

```bash
# AI 模型（API Key 方式）
export ANTHROPIC_API_KEY="sk-ant-xxx"
export OPENAI_API_KEY="sk-xxx"
export GEMINI_API_KEY="xxx"

# 飞书配置
export FEISHU_APP_ID="cli_xxx"
export FEISHU_APP_SECRET="xxx"

# OpenClaw 配置
export OPENCLAW_CONFIG_PATH="~/.openclaw/openclaw.json"
export OPENCLAW_STATE_DIR="~/.openclaw"
export OPENCLAW_GATEWAY_TOKEN="随机令牌"
```

## 📚 相关文档

- 完整安装指南：`FEISHU_SETUP_CN.md`
- 飞书频道文档：`docs/channels/feishu.md`
- 官方文档：https://docs.openclaw.ai
- GitHub：https://github.com/openclaw/openclaw

## 🆘 获取帮助

1. 查看日志：`pnpm openclaw logs --follow`
2. 运行诊断：`pnpm openclaw doctor`
3. 查看文档：`docs/channels/feishu.md`
4. 提交 Issue：https://github.com/openclaw/openclaw/issues
5. Discord 社区：https://discord.gg/clawd

## 💡 提示

- 使用 `pnpm openclaw --help` 查看所有命令
- 使用 `pnpm openclaw <command> --help` 查看命令详情
- 配置文件支持 JSON5 格式（可以添加注释）
- 建议使用 `dmPolicy: "pairing"` 保护隐私
- 定期备份 `~/.openclaw/` 目录
