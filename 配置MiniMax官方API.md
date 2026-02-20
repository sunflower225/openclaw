# 配置 MiniMax 官方 API

## 第 1 步：获取 MiniMax API Key

1. 访问：https://platform.minimaxi.com/user-center/basic-information/interface-key
2. 注册/登录 MiniMax 账号
3. 点击「创建 API Key」
4. 复制生成的 API key（格式：`sk-xxx`）

## 第 2 步：配置 OpenClaw

获取 API key 后，运行以下命令：

```bash
cd /Users/muheng/workspace/openclaw

# 设置 MiniMax API key
export MINIMAX_API_KEY="你的API密钥"
echo 'export MINIMAX_API_KEY="你的API密钥"' >> ~/.profile

# 配置主模型
pnpm openclaw config set agents.defaults.model.primary "minimax/abab6.5s-chat"

# 配置备用模型
pnpm openclaw config set agents.defaults.model.fallbacks '["minimax/abab6.5-chat", "minimax/abab5.5-chat"]'

# 更新 Gateway plist 环境变量
cat ~/Library/LaunchAgents/ai.openclaw.gateway.plist | \
  sed 's/<key>GEMINI_API_KEY<\/key>/<key>MINIMAX_API_KEY<\/key>/' | \
  sed 's|<string>AIzaSyDUSrzltiXg01YOF9FxZrONhFYBnPWb2EA</string>|<string>你的API密钥</string>|' \
  > /tmp/gateway-minimax.plist

mv /tmp/gateway-minimax.plist ~/Library/LaunchAgents/ai.openclaw.gateway.plist

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

## MiniMax 模型说明

### abab6.5s-chat（推荐）

- 性能：接近 GPT-4
- 速度：非常快
- 成本：免费额度 + 超低价格
- 适用：日常对话、代码生成

### abab6.5-chat

- 性能：强大
- 速度：快
- 成本：略高于 6.5s
- 适用：复杂任务

### abab5.5-chat

- 性能：优秀
- 速度：快
- 成本：最便宜
- 适用：简单任务

## 免费额度

- ✅ 新用户赠送免费额度
- ✅ 每日免费调用次数
- ✅ 超出后按量计费（非常便宜）

## 价格（参考）

- abab6.5s-chat: ¥0.015/千tokens
- abab6.5-chat: ¥0.03/千tokens
- abab5.5-chat: ¥0.005/千tokens

## 测试

配置完成后，在飞书中发送消息给「小龙虾🦞」机器人测试。

---

**请先访问 MiniMax 官网获取 API key，然后告诉我，我会帮你完成配置。**

网址：https://platform.minimaxi.com/user-center/basic-information/interface-key
