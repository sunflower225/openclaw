#!/bin/bash
# 配置 OpenClaw 使用 Google Gemini

set -e

echo "==================================="
echo "配置 OpenClaw 使用 Google Gemini"
echo "==================================="
echo ""

if [ -z "$1" ]; then
    echo "用法: ./配置Gemini.sh <你的Gemini-API-Key>"
    echo ""
    echo "请先访问 https://aistudio.google.com/apikey 获取 API key"
    exit 1
fi

GEMINI_API_KEY="$1"

cd /Users/muheng/workspace/openclaw

echo "设置环境变量..."
export GEMINI_API_KEY="$GEMINI_API_KEY"

# 添加到 ~/.profile
if ! grep -q "GEMINI_API_KEY" ~/.profile 2>/dev/null; then
    echo "export GEMINI_API_KEY=\"$GEMINI_API_KEY\"" >> ~/.profile
    echo "✅ 已添加到 ~/.profile"
else
    echo "⚠️  ~/.profile 中已存在 GEMINI_API_KEY，跳过"
fi

echo ""
echo "配置主模型为 Gemini 2.0 Flash..."
pnpm openclaw config set agents.defaults.model.primary "gemini/gemini-2.0-flash-exp"

echo ""
echo "配置备用模型..."
pnpm openclaw config set agents.defaults.model.fallbacks '["gemini/gemini-1.5-pro", "gemini/gemini-1.5-flash"]'

echo ""
echo "当前配置："
pnpm openclaw config get agents.defaults.model

echo ""
echo "停止 CLIProxyAPI（如果在运行）..."
pkill -9 -f cliproxyapi || true

echo ""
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
echo ""
