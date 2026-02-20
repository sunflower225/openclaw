# 获取 MiniMax Group ID 和 API Key

## 问题

MiniMax API 需要两个参数：

1. **Group ID**（组 ID）
2. **API Key**（API 密钥）

你之前只提供了 API Key，但没有提供 Group ID，这导致认证失败。

## 获取步骤

### 1. 登录 MiniMax 平台

访问：https://www.minimax.io/platform/user-center/basic-information

### 2. 获取 Group ID

在用户中心的基本信息页面，你会看到 **Group ID**（组 ID）。

复制这个 Group ID。

### 3. 获取 API Key

1. 在同一页面，找到 "API Keys" 部分
2. 点击 "Create new secret key"（创建新密钥）
3. 可以给密钥起个名字（可选）
4. 点击 "Create"（创建）
5. 复制显示的 API Key（只会显示一次，请妥善保存）

## 配置格式

MiniMax 的认证需要在 HTTP 请求头中同时提供：

- `Authorization: Bearer {API_KEY}`
- `X-Group-Id: {GROUP_ID}`

## 下一步

请提供：

1. 你的 MiniMax Group ID
2. 确认你的 API Key 是否正确

格式示例：

```
Group ID: 1234567890
API Key: sk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```
