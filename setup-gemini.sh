#!/bin/bash
# Google Gemini API 配置脚本

echo "==================================="
echo "Google Gemini API 配置"
echo "==================================="
echo ""
echo "请输入你的 Google Gemini API key:"
echo "（从 https://aistudio.google.com/app/apikey 获取）"
read -r GEMINI_KEY

if [ -z "$GEMINI_KEY" ]; then
    echo "❌ 错误：API key 不能为空"
    exit 1
fi

echo ""
echo "测试 API key..."
TEST_RESULT=$(curl -s "https://generativelanguage.googleapis.com/v1beta/models?key=$GEMINI_KEY" | grep -o '"name"' | head -1)

if [ -z "$TEST_RESULT" ]; then
    echo "❌ 错误：API key 无效或网络连接失败"
    exit 1
fi

echo "✅ API key 验证成功"
echo ""

# 设置环境变量
export GOOGLE_API_KEY="$GEMINI_KEY"
echo "export GOOGLE_API_KEY=\"$GEMINI_KEY\"" >> ~/.profile

echo "配置 OpenClaw..."
cd /Users/muheng/workspace/openclaw

# 配置模型
pnpm openclaw config set agents.defaults.model.primary "google/gemini-2.0-flash-exp" > /dev/null 2>&1
pnpm openclaw config set agents.defaults.model.fallbacks '["google/gemini-1.5-pro"]' > /dev/null 2>&1

# 禁用其他提供商
pnpm openclaw config set plugins.entries.google-antigravity-auth.enabled false > /dev/null 2>&1

echo "重启 Gateway..."
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist 2>/dev/null
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist 2>/dev/null

echo ""
echo "==================================="
echo "✅ Google Gemini API 配置完成！"
echo "==================================="
echo ""
echo "配置详情："
echo "- 主模型: google/gemini-2.0-flash-exp"
echo "- 备用模型: google/gemini-1.5-pro"
echo "- 免费配额: 每天 1500 次请求"
echo ""
echo "请在飞书中向'小龙虾🦞'发送消息测试"
