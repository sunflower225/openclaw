# 切换到 OpenAI GPT 模型

## 配置完成 ✅

已成功从 Google Antigravity 切换到 OpenAI GPT 模型。

## 配置详情

### 1. API 密钥设置

- OpenAI API 密钥已添加到环境变量 `OPENAI_API_KEY`
- 密钥已保存到 `~/.profile`，系统重启后自动加载

### 2. 模型配置

- **主模型**: `openai/gpt-4o` (GPT-4 Omni，最新最强模型)
- **备用模型**:
  - `openai/gpt-4o-mini` (更快速的轻量版本)
  - `openai/gpt-4-turbo` (高性能版本)

### 3. 插件状态

- Google Antigravity 插件已禁用
- Feishu 插件保持启用

### 4. Gateway 状态

- Gateway 已重启并应用新配置
- 状态: ✅ 运行正常
- Feishu 频道: ✅ 已启用、已配置、运行中

## 测试

现在可以在飞书中向"小龙虾🦞"发送消息测试：

```
你好，现在用的是什么模型？
```

机器人应该会回复它正在使用 OpenAI GPT-4o 模型。

## 优势

相比 Google Antigravity：

- ✅ 更稳定的服务
- ✅ 更快的响应速度
- ✅ 更好的中文理解能力
- ✅ ChatGPT Business 订阅支持

## 配置文件位置

- 主配置: `~/.openclaw/openclaw.json`
- 环境变量: `~/.profile`
- Gateway 日志: `/tmp/openclaw/openclaw-*.log`

## 如需调整

如果想切换到其他 OpenAI 模型：

```bash
# 切换到 GPT-4 Turbo
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-4-turbo"

# 切换到 GPT-3.5 Turbo (更便宜)
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-3.5-turbo"

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

## 注意事项

- OpenAI API 按使用量计费，请注意用量
- ChatGPT Business 订阅提供更高的速率限制
- 如遇到速率限制，备用模型会自动启用
