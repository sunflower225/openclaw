# OpenClaw 飞书机器人 + Google Antigravity 完整指南

欢迎！这个指南将帮助你在 macOS 上安装 OpenClaw，集成到飞书，并使用 Google 提供的免费 AI 模型。

## 📚 文档索引

| 文档                               | 说明                    | 适用场景     |
| ---------------------------------- | ----------------------- | ------------ |
| **README_SETUP_CN.md**             | 本文档，总览            | 开始阅读     |
| **FEISHU_SETUP_CN.md**             | 飞书集成完整指南        | 首次安装     |
| **GOOGLE_ANTIGRAVITY_SETUP_CN.md** | Google Antigravity 配置 | 使用免费模型 |
| **QUICK_REFERENCE_CN.md**          | 快速参考卡片            | 日常使用     |

## 🚀 快速开始（三步走）

### 方案 A：使用 Google 免费模型（推荐）

```bash
# 1. 配置 Google Antigravity
./setup-antigravity.sh

# 2. 配置飞书
pnpm openclaw channels add
# 选择 Feishu，输入 App ID 和 App Secret

# 3. 启动
./start-feishu.sh
```

### 方案 B：使用 Anthropic/OpenAI（需要 API Key）

```bash
# 1. 设置 API Key
export ANTHROPIC_API_KEY="sk-ant-你的密钥"
# 或
export OPENAI_API_KEY="sk-你的密钥"

# 2. 配置飞书
pnpm openclaw channels add

# 3. 启动
./start-feishu.sh
```

## 📋 详细步骤

### 第一步：选择 AI 模型提供商

你有三个选择：

#### 选项 1：Google Antigravity（推荐，可能免费）

**优势：**

- ✅ 使用 Google Cloud 账号（OAuth）
- ✅ 可能有免费配额
- ✅ 支持 Gemini 和 Claude 模型
- ✅ 无需单独的 API 密钥

**配置：**

```bash
./setup-antigravity.sh
```

详细文档：`GOOGLE_ANTIGRAVITY_SETUP_CN.md`

#### 选项 2：Anthropic Claude（付费）

**优势：**

- ✅ 最强大的 Claude 模型
- ✅ 配置简单
- ✅ 稳定可靠

**配置：**

```bash
export ANTHROPIC_API_KEY="sk-ant-你的密钥"
```

获取密钥：https://console.anthropic.com/

#### 选项 3：OpenAI GPT（付费）

**优势：**

- ✅ GPT 系列模型
- ✅ 配置简单
- ✅ 广泛支持

**配置：**

```bash
export OPENAI_API_KEY="sk-你的密钥"
```

获取密钥：https://platform.openai.com/api-keys

### 第二步：配置飞书机器人

1. **创建飞书应用**
   - 访问 [飞书开放平台](https://open.feishu.cn/app)
   - 创建企业自建应用
   - 获取 App ID 和 App Secret

2. **配置 OpenClaw**

   ```bash
   pnpm openclaw channels add
   ```

   选择 Feishu，输入凭证

3. **完成飞书配置**
   - 配置权限
   - 启用机器人
   - 设置事件订阅（需要先启动 Gateway）

详细步骤：`FEISHU_SETUP_CN.md`

### 第三步：启动和测试

```bash
# 启动 Gateway
./start-feishu.sh

# 或者手动启动
pnpm openclaw gateway
```

在飞书中测试：

1. 找到你的机器人
2. 发送消息
3. 批准配对：`pnpm openclaw pairing approve feishu <配对码>`
4. 开始对话！

## 🎯 推荐配置

### 免费用户推荐配置

使用 Google Antigravity + Gemini Flash：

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

### 付费用户推荐配置

使用 Claude Opus + 回退：

```json
{
  "agent": {
    "model": "anthropic/claude-opus-4-6",
    "fallbacks": [
      "anthropic/claude-sonnet-4-5",
      "google-antigravity/gemini-3-flash"
    ]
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

## 📖 常用命令速查

### Gateway 管理

```bash
pnpm openclaw gateway              # 启动
pnpm openclaw gateway status       # 状态
pnpm openclaw gateway restart      # 重启
pnpm openclaw logs --follow        # 日志
```

### 模型管理

```bash
pnpm openclaw models list          # 查看模型
pnpm openclaw models auth list     # 认证状态
```

### 配对管理

```bash
pnpm openclaw pairing list feishu           # 查看请求
pnpm openclaw pairing approve feishu <码>  # 批准
```

### 飞书聊天命令

```
/status                            # 查看状态
/model <模型名>                    # 切换模型
/reset                             # 重置会话
/think <level>                     # 设置思考级别
```

完整命令列表：`QUICK_REFERENCE_CN.md`

## 🔧 故障排查

### 问题：Gateway 无法启动

```bash
# 检查端口占用
lsof -i :18789

# 查看日志
pnpm openclaw logs --follow

# 运行诊断
pnpm openclaw doctor
```

### 问题：机器人不响应

1. 检查 Gateway 状态：`pnpm openclaw gateway status`
2. 查看日志：`pnpm openclaw logs --follow`
3. 确认飞书配置正确
4. 确认已批准配对

### 问题：模型认证失败

```bash
# Google Antigravity
pnpm openclaw models auth login --provider google-antigravity --set-default

# 查看认证状态
pnpm openclaw models auth list
```

### 问题：配额不足

- Google Antigravity：检查 Google Cloud Console 配额
- Anthropic/OpenAI：检查账户余额
- 切换到更轻量的模型（如 gemini-3-flash）

## 📁 重要文件位置

| 路径                        | 说明       |
| --------------------------- | ---------- |
| `~/.openclaw/openclaw.json` | 主配置文件 |
| `~/.openclaw/credentials/`  | 认证凭证   |
| `~/.openclaw/sessions/`     | 会话数据   |
| `~/.openclaw/logs/`         | 日志文件   |

## 🌟 最佳实践

1. **安全性**
   - 使用 `dmPolicy: "pairing"` 保护隐私
   - 不要将 API 密钥提交到代码仓库
   - 定期轮换密钥

2. **性能优化**
   - 使用流式输出（`streaming: true`）
   - 配置模型回退
   - 选择合适的模型（Flash vs Pro vs Opus）

3. **成本控制**
   - 优先使用 Google Antigravity 的免费配额
   - 设置 Google Cloud 预算提醒
   - 使用轻量模型处理简单任务

4. **可靠性**
   - 配置多个模型回退
   - 使用 systemd/launchd 管理 Gateway
   - 定期备份配置文件

## 🆘 获取帮助

### 文档资源

- 本地文档：`docs/` 目录
- 官方文档：https://docs.openclaw.ai
- GitHub：https://github.com/openclaw/openclaw

### 社区支持

- Discord：https://discord.gg/clawd
- GitHub Issues：https://github.com/openclaw/openclaw/issues

### 诊断工具

```bash
pnpm openclaw doctor               # 运行诊断
pnpm openclaw logs --follow        # 查看日志
pnpm openclaw gateway status       # 检查状态
```

## 🎓 进阶主题

完成基础配置后，你可以探索：

1. **多智能体路由**
   - 为不同用户/群组配置不同的 AI 助手
   - 文档：`docs/gateway/configuration-reference.md`

2. **工具和技能**
   - 启用浏览器控制、代码执行等工具
   - 文档：`docs/tools/`

3. **自定义工作流**
   - 配置 Hooks 和自动化
   - 文档：`docs/automation/`

4. **Canvas 和语音**
   - 启用可视化界面和语音交互
   - 文档：`docs/platforms/mac/`

## 📝 更新日志

查看项目更新：

```bash
# 查看当前版本
pnpm openclaw --version

# 更新到最新版本
pnpm openclaw update --channel stable
```

## 🙏 致谢

- OpenClaw 项目：https://github.com/openclaw/openclaw
- 飞书开放平台：https://open.feishu.cn
- Google Cloud：https://cloud.google.com

---

**祝你使用愉快！🦞**

如有问题，请参考详细文档或在 GitHub 提交 Issue。
