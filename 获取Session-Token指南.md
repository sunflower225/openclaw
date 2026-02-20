# 如何获取 ChatGPT Session Token

## 步骤 1：登录 ChatGPT

在浏览器中访问：https://chatgpt.com

确保使用你的 **ChatGPT Business 账号**登录。

## 步骤 2：打开开发者工具

### macOS

按 `Cmd + Option + I`

### Windows/Linux

按 `F12` 或 `Ctrl + Shift + I`

## 步骤 3：进入 Application 标签页

1. 在开发者工具顶部，找到 **Application** 标签
2. 如果看不到，点击 `>>` 按钮查找

## 步骤 4：查找 Cookies

1. 在左侧面板中，展开 **Cookies**
2. 点击 **https://chatgpt.com**

## 步骤 5：找到 Session Token

在右侧的 Cookie 列表中，找到名为：

```
__Secure-next-auth.session-token
```

## 步骤 6：复制 Token

1. 点击这个 Cookie
2. 在下方的详情中，找到 **Value** 字段
3. 双击 Value 的值，全选
4. 按 `Cmd+C` (macOS) 或 `Ctrl+C` (Windows/Linux) 复制

## Token 格式

Session Token 通常是一个很长的字符串，类似：

```
eyJhbGciOiJkaXIiLCJlbmMiOiJBMjU2R0NNIn0..xxxxx.yyyyy.zzzzz
```

## 注意事项

⚠️ **重要**：

1. Session Token 是敏感信息，不要分享给他人
2. Token 通常有效期为 30 天
3. 如果退出登录，Token 会失效
4. 如果更改密码，Token 会失效

## 下一步

获取 Token 后，运行：

```bash
./手动创建Codex认证.sh
```

按提示输入邮箱和 Token。

## 故障排除

### 找不到 \_\_Secure-next-auth.session-token

**可能原因**：

1. 没有登录 ChatGPT
2. 使用了隐私模式/无痕模式
3. 浏览器禁用了 Cookies

**解决方案**：

1. 确保正常登录（不是隐私模式）
2. 刷新页面
3. 重新登录

### Token 复制不完整

**解决方案**：

1. 确保双击 Value 字段全选
2. 或者右键点击 → Copy Value
3. 粘贴到文本编辑器中检查是否完整

### Token 无效

**可能原因**：

1. 复制时包含了多余的空格
2. Token 已过期
3. 账号不是 Business 账号

**解决方案**：

1. 重新复制，确保没有多余字符
2. 重新登录获取新 Token
3. 确认账号类型

---

**准备好了吗？获取 Token 后运行脚本！** 🚀
