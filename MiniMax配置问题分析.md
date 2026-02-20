# MiniMax 配置问题分析

## 问题

MiniMax API 返回 401 认证错误：

```
HTTP 401 authentication_error: invalid api key
```

## 原因分析

根据源代码分析：

### 1. OpenClaw 的 MiniMax 实现

OpenClaw 将 MiniMax 配置为使用 Anthropic Messages API 格式：

- Base URL: `https://api.minimax.io/anthropic`
- API: `anthropic-messages`

这意味着 OpenClaw 会使用 Anthropic 的请求格式，包括请求头：

```
x-api-key: {API_KEY}
anthropic-version: 2023-06-01
```

### 2. MiniMax 官方 API 要求

根据 MiniMax 官方文档，API 调用需要：

1. **Group ID**（组 ID）
2. **API Key**（API 密钥）

请求头格式：

```
Authorization: Bearer {API_KEY}
X-Group-Id: {GROUP_ID}
```

### 3. 冲突

OpenClaw 的实现假设 MiniMax 完全兼容 Anthropic API，但实际上：

- MiniMax 需要 `Authorization: Bearer` 而不是 `x-api-key`
- MiniMax 需要额外的 `X-Group-Id` 请求头

## 解决方案

### 方案 1：使用 MiniMax Portal OAuth（推荐）

OpenClaw 支持 `minimax-portal` provider，这可能是通过 OAuth 认证的方式。

### 方案 2：等待 OpenClaw 更新

OpenClaw 需要更新 MiniMax provider 的实现，添加对 Group ID 的支持。

### 方案 3：使用其他免费模型

考虑使用其他已经正确集成的免费模型：

- Moonshot（月之暗面）
- Qwen（通义千问）
- DeepSeek

## 建议

由于 MiniMax 的 API 格式与 OpenClaw 当前实现不兼容，建议：

1. **短期**：使用其他免费模型（如 DeepSeek、Moonshot）
2. **长期**：等待 OpenClaw 更新 MiniMax 支持，或向 OpenClaw 提交 PR 添加 Group ID 支持

## 下一步

你想：

1. 尝试配置 DeepSeek 或其他免费模型？
2. 尝试 MiniMax Portal OAuth 方式？
3. 暂时使用有限额度的付费模型（如 OpenAI）？
