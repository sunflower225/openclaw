# 如何获取 OpenAI API 密钥

## 正确步骤

### 第 1 步：访问 API Keys 页面

直接访问这个链接：

```
https://platform.openai.com/api-keys
```

**不要**去"服务账户"页面！

### 第 2 步：检查账户余额

在创建密钥之前，先检查你的账户是否有余额：

1. 访问：https://platform.openai.com/settings/organization/billing/overview
2. 查看 "Credit balance"（余额）
3. 如果余额为 $0，需要先充值

### 第 3 步：添加付费方式（如果需要）

如果没有余额：

1. 在 Billing 页面点击 "Add payment method"
2. 添加信用卡信息
3. 充值（建议至少 $10-20）
   - 点击 "Add to credit balance"
   - 输入金额（例如 $20）
   - 确认支付

### 第 4 步：创建 API 密钥

1. 访问：https://platform.openai.com/api-keys
2. 点击 "+ Create new secret key" 按钮
3. 在弹出的对话框中：
   - **Name**: 输入一个名称（例如 "OpenClaw Bot"）
   - **Permissions**: 选择 "All"（所有权限）
   - **不要选择项目**（留空或选择 "All projects"）
4. 点击 "Create secret key"
5. **立即复制密钥**（格式：`sk-...`，不是 `sk-proj-...`）
   - ⚠️ 这个密钥只会显示一次，关闭后无法再查看
   - 建议保存到安全的地方

### 第 5 步：验证密钥

复制密钥后，在终端测试：

```bash
# 替换 YOUR_API_KEY 为你的实际密钥
curl https://api.openai.com/v1/models \
  -H "Authorization: Bearer YOUR_API_KEY" | jq -r '.data[0].id'
```

如果返回模型名称（例如 `gpt-5.2`），说明密钥有效。

如果返回错误，说明：

- 密钥无效
- 或者账户没有余额

### 第 6 步：配置 OpenClaw

```bash
# 设置环境变量
export OPENAI_API_KEY="你的新密钥"
echo 'export OPENAI_API_KEY="你的新密钥"' >> ~/.profile

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist

# 测试
sleep 3
pnpm openclaw channels status --probe
```

## 常见问题

### Q: 我的密钥是 `sk-proj-...` 开头，为什么不行？

A: `sk-proj-...` 是**项目级别的密钥**，通常没有配额。你需要创建**用户级别的密钥**（`sk-...` 开头，不带 `proj`）。

### Q: 我有 ChatGPT Business 订阅，为什么还要付费？

A: ChatGPT Business 订阅只包含网页和应用的使用，API 访问需要单独付费。这是两个不同的服务。

### Q: API 使用会很贵吗？

A: 取决于使用量。参考价格（每 1M tokens）：

- GPT-5.2: 约 $10-15
- GPT-4o: 约 $2.5-10
- GPT-3.5: 约 $0.5-1.5

一般个人使用，每月 $10-20 足够。

### Q: 有没有免费的替代方案？

A: 有！如果不想付费，可以使用：

1. **Google Gemini**（免费）
   - 访问：https://aistudio.google.com/app/apikey
   - 免费配额：每分钟 15 次请求
   - 性能接近 GPT-4

2. **Google Antigravity**（免费但不稳定）
   - 你之前用的方案
   - 优点：完全免费
   - 缺点：经常断线

3. **本地模型 Ollama**（免费）
   - 完全离线运行
   - 需要较好的硬件

### Q: 如何查看 API 使用量和费用？

A: 访问：https://platform.openai.com/usage

可以看到：

- 每日使用量
- 累计费用
- 按模型分类的统计

### Q: 如何设置使用限额？

A: 在 Billing 页面可以设置：

- 每月最大支出限额
- 余额不足时的通知

建议设置一个合理的限额（例如 $50/月），避免意外超支。

## 截图说明

你发的截图是"服务账户"页面，这个是错误的。正确的页面应该是：

**正确页面**：

- URL: https://platform.openai.com/api-keys
- 标题: "API keys"
- 有一个 "+ Create new secret key" 按钮
- 列表显示你已创建的密钥

**错误页面**（你当前的页面）：

- 标题: "服务账户" 或 "Service accounts"
- 这是用于企业级的机器对机器认证
- 不适合个人使用

## 下一步

1. 访问正确的页面：https://platform.openai.com/api-keys
2. 检查账户余额，如果为 $0 则充值
3. 创建新的 API 密钥（`sk-...` 格式）
4. 告诉我新密钥，我帮你配置

或者，如果你不想付费，告诉我，我帮你配置免费的 Google Gemini。
