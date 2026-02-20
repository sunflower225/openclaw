# MiniMax API Key 认证失败

## 错误信息

```
HTTP 401 authentication_error: invalid api key (request_id: 05e22c68bfaadd74a8cc988e118c8e2f)
```

## 当前 API Key

```text
sk-api-REDACTED
```

## 可能的原因

1. **API Key 格式错误**：MiniMax 的 API key 可能不是以 `sk-api-` 开头
2. **API Key 已失效**：需要重新生成
3. **API Key 权限不足**：可能需要特定的权限设置
4. **API 端点错误**：OpenClaw 使用的是 `https://api.minimax.io/anthropic`，可能需要使用不同的端点

## MiniMax API 文档

根据 MiniMax 官方文档，需要确认：

1. API Key 的正确格式
2. 是否需要在 MiniMax 控制台中激活 API 访问
3. 是否有免费额度限制

## 下一步

1. 访问 MiniMax 控制台：https://platform.minimaxi.com/
2. 检查 API Key 状态
3. 确认 API Key 格式
4. 如果需要，重新生成 API Key
