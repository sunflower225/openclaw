# MiniMax 配置测试

## 当前状态

1. ✅ MiniMax API Key 已添加到 Gateway plist
2. ✅ Gateway 服务已重启
3. ✅ 环境变量 MINIMAX_API_KEY 已正确加载
4. ✅ 模型配置已更新为 minimax/abab6.5s-chat

## 模型状态

```
minimax/abab6.5s-chat    -    -    -    -    default,missing
minimax/abab6.5-chat     -    -    -    -    fallback#1,missing
minimax/abab5.5-chat     -    -    -    -    fallback#2,missing
```

模型显示为 "missing" 状态，这可能是因为：

1. MiniMax provider 需要显式配置
2. 模型 ID 格式不正确

## 正确的 MiniMax 模型 ID

根据源代码 `src/agents/models-config.providers.ts`，MiniMax 的模型 ID 应该是：

- `MiniMax-M2.1` (默认模型)
- `MiniMax-M2.1-lightning`
- `MiniMax-VL-01` (视觉模型)
- `MiniMax-M2.5`
- `MiniMax-M2.5-Lightning`

## 下一步

需要更新配置文件中的模型 ID：

- 从 `minimax/abab6.5s-chat` 改为 `minimax/MiniMax-M2.1`
- 从 `minimax/abab6.5-chat` 改为 `minimax/MiniMax-M2.5`
- 从 `minimax/abab5.5-chat` 改为 `minimax/MiniMax-M2.1-lightning`
