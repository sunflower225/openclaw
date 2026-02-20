# CLIProxyAPI OAuth 登录指南

## 当前状态

✅ CLIProxyAPI 服务已启动（端口 8000）
❌ 还未完成 OAuth 登录（显示 "0 clients"）

## 登录步骤（使用 CLI 工具）

### 第 1 步：运行登录脚本

```bash
cd /Users/muheng/workspace/openclaw
./login-codex.sh
```

或者手动运行：

```bash
cd /Users/muheng/workspace/openclaw/CLIProxyAPI
./cliproxyapi -codex-login -config config.yaml
```

### 第 2 步：完成 OAuth 认证

1. 脚本会自动打开浏览器
2. 跳转到 ChatGPT 登录页面
3. 使用你的 **ChatGPT Business 账号**登录
4. 授权 CLIProxyAPI 访问你的账户
5. 完成后浏览器会显示成功消息

### 第 3 步：验证登录成功

登录成功后：

1. 认证信息会保存到 `~/.cli-proxy-api/` 目录
2. CLIProxyAPI 会自动加载新的认证

查看认证文件：

```bash
ls -la ~/.cli-proxy-api/
```

应该看到类似 `codex-xxx.json` 的文件。

### 第 4 步：重启 CLIProxyAPI（如果需要）

如果 CLIProxyAPI 已经在运行，它应该会自动检测新的认证文件。

查看日志，应该显示：

```
[info] loaded 1 file-based clients
[info] full client load complete - 1 clients (1 auth files + ...)
```

如果没有自动加载，重启 CLIProxyAPI：

```bash
# 停止当前进程
pkill -f cliproxyapi

# 重新启动
cd /Users/muheng/workspace/openclaw/CLIProxyAPI
nohup ./cliproxyapi > /tmp/cliproxyapi.log 2>&1 &
```

## 可用的模型

登录成功后，你可以使用以下模型：

### GPT-5 系列（推荐）

- `gpt-5` - GPT-5 标准版
- `gpt-5.2` - GPT-5.2 最新版
- `gpt-5.2-codex` - GPT-5.2 Codex 编程版

### GPT-4 系列（备用）

- `gpt-4o` - GPT-4 Omni
- `gpt-4-turbo` - GPT-4 Turbo
- `gpt-4` - GPT-4 标准版

## 配置 OpenClaw

### 方法 1：自动配置脚本

```bash
cd /Users/muheng/workspace/openclaw
./configure-cliproxyapi.sh
```

### 方法 2：手动配置

```bash
cd /Users/muheng/workspace/openclaw

# 配置主模型为 GPT-5.2
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2"

# 配置备用模型
pnpm openclaw config set agents.defaults.model.fallbacks '["openai/gpt-5.2-codex", "openai/gpt-4o"]'

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist

echo "✅ OpenClaw 配置完成！"
```

## 测试

### 1. 检查 CLIProxyAPI 状态

```bash
# 查看进程输出
curl http://localhost:8000/health

# 或者查看日志（在另一个终端）
tail -f /tmp/cliproxyapi.log
```

### 2. 测试 API 调用

```bash
curl http://localhost:8000/v1/models \
  -H "Authorization: Bearer openclaw-key-2026"
```

应该返回可用的模型列表。

### 3. 在飞书中测试

发送消息给「小龙虾🦞」机器人，测试对话功能。

## 常见问题

### Q1: 浏览器打不开 http://localhost:8000/auth

**解决方案**：

1. 检查 CLIProxyAPI 是否在运行：

   ```bash
   lsof -i :8000
   ```

2. 如果没有运行，重新启动：
   ```bash
   cd /Users/muheng/workspace/openclaw/CLIProxyAPI
   ./cliproxyapi
   ```

### Q2: OAuth 登录后没有反应

**解决方案**：

1. 检查终端日志，看是否有错误信息
2. 确保使用的是 **ChatGPT Business 账号**（不是免费账号）
3. 尝试清除浏览器缓存后重新登录

### Q3: 登录成功但 OpenClaw 还是报错

**解决方案**：

1. 确认 Gateway plist 中的环境变量正确：

   ```bash
   cat ~/Library/LaunchAgents/ai.openclaw.gateway.plist | grep -A 2 "OPENAI"
   ```

   应该显示：

   ```xml
   <key>OPENAI_BASE_URL</key>
   <string>http://localhost:8000/v1</string>
   <key>OPENAI_API_KEY</key>
   <string>openclaw-key-2026</string>
   ```

2. 重启 Gateway：
   ```bash
   launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
   launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
   ```

### Q4: 模型名称不对

CLIProxyAPI 使用的模型名称可能与 OpenAI 官方不同。

**查看可用模型**：

```bash
curl http://localhost:8000/v1/models \
  -H "Authorization: Bearer openclaw-key-2026" | jq '.data[].id'
```

然后使用返回的模型名称配置 OpenClaw。

## 保持 CLIProxyAPI 运行

### 方法 1：使用 tmux（推荐）

```bash
# 创建新会话
tmux new -s cliproxyapi

# 启动服务
cd /Users/muheng/workspace/openclaw/CLIProxyAPI
./cliproxyapi

# 按 Ctrl+B 然后按 D 退出会话（服务继续运行）

# 重新连接
tmux attach -t cliproxyapi
```

### 方法 2：使用 nohup

```bash
cd /Users/muheng/workspace/openclaw/CLIProxyAPI
nohup ./cliproxyapi > /tmp/cliproxyapi.log 2>&1 &

# 查看日志
tail -f /tmp/cliproxyapi.log
```

### 方法 3：创建 LaunchAgent（开机自启）

创建文件 `~/Library/LaunchAgents/com.user.cliproxyapi.plist`：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.user.cliproxyapi</string>
    <key>ProgramArguments</key>
    <array>
        <string>/Users/muheng/workspace/openclaw/CLIProxyAPI/cliproxyapi</string>
    </array>
    <key>WorkingDirectory</key>
    <string>/Users/muheng/workspace/openclaw/CLIProxyAPI</string>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>/tmp/cliproxyapi.log</string>
    <key>StandardErrorPath</key>
    <string>/tmp/cliproxyapi.log</string>
</dict>
</plist>
```

加载服务：

```bash
launchctl load ~/Library/LaunchAgents/com.user.cliproxyapi.plist
```

## 下一步

1. ✅ 在浏览器中打开 http://localhost:8000/auth
2. ✅ 使用 ChatGPT Business 账号登录
3. ✅ 验证登录成功（查看终端日志）
4. ✅ 配置 OpenClaw 使用 CLIProxyAPI
5. ✅ 在飞书中测试机器人

---

**现在请打开浏览器，访问 http://localhost:8000/auth 开始 OAuth 登录！** 🚀
