#!/bin/bash
# 配置 OpenClaw 使用 CLIProxyAPI

set -e

echo "==================================="
echo "配置 OpenClaw 使用 CLIProxyAPI"
echo "==================================="
echo ""

cd /Users/muheng/workspace/openclaw

# 检查 CLIProxyAPI 是否在运行
if ! lsof -i :8000 > /dev/null 2>&1; then
    echo "❌ CLIProxyAPI 未运行！"
    echo ""
    echo "请先启动 CLIProxyAPI："
    echo "  cd /Users/muheng/workspace/openclaw/CLIProxyAPI"
    echo "  ./cliproxyapi"
    echo ""
    exit 1
fi

echo "✅ CLIProxyAPI 正在运行"
echo ""

# 测试 API 连接
echo "测试 API 连接..."
if curl -s http://localhost:8000/health > /dev/null 2>&1; then
    echo "✅ API 连接正常"
else
    echo "⚠️  API 连接失败，但继续配置..."
fi
echo ""

# 配置模型
echo "配置主模型为 GPT-5.2..."
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2"

echo "配置备用模型..."
pnpm openclaw config set agents.defaults.model.fallbacks '["openai/gpt-5.2-codex", "openai/gpt-4o"]'

echo ""
echo "当前配置："
pnpm openclaw config get agents.defaults.model
echo ""

# 重启 Gateway
echo "重启 OpenClaw Gateway..."
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist 2>/dev/null || true
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist

echo ""
echo "等待 Gateway 启动..."
sleep 3

# 检查 Gateway 状态
if pnpm openclaw gateway status > /dev/null 2>&1; then
    echo "✅ Gateway 启动成功"
else
    echo "⚠️  Gateway 状态未知，请手动检查"
fi

echo ""
echo "==================================="
echo "✅ 配置完成！"
echo "==================================="
echo ""
echo "下一步："
echo "1. 在飞书中发送消息给「小龙虾🦞」"
echo "2. 测试对话功能"
echo ""
echo "如果遇到问题："
echo "- 查看日志: pnpm openclaw logs --follow"
echo "- 检查状态: pnpm openclaw gateway status"
echo "- 查看 CLIProxyAPI 日志: tail -f /tmp/cliproxyapi.log"
echo ""
