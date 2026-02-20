#!/bin/bash

# 测试 OpenAI API 并列出可用模型
export OPENAI_API_KEY="sk-proj-REDACTED"

echo "测试 OpenAI API 连接..."
curl -s https://api.openai.com/v1/models \
  -H "Authorization: Bearer $OPENAI_API_KEY" | jq -r '.data[]? | select(.id | contains("gpt") or contains("o1") or contains("o3")) | .id' | sort

echo ""
echo "如果上面显示错误，说明 API key 有问题"
