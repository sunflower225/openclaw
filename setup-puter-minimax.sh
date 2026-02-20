#!/bin/bash

echo "==================================="
echo "配置 MiniMax 免费版（Puter.com）"
echo "==================================="
echo ""

# 进入代理目录
cd puter-minimax-proxy

# 安装依赖
echo "安装依赖..."
npm install

# 启动代理服务
echo ""
echo "启动代理服务..."
node puter-proxy.js &
PROXY_PID=$!

echo "代理服务 PID: $PROXY_PID"
sleep 3

# 测试代理
echo ""
echo "测试代理服务..."
curl -s http://localhost:8000/health | jq .

# 配置 OpenClaw
echo ""
echo "配置 OpenClaw..."
cd /Users/muheng/workspace/openclaw

export OPENAI_BASE_URL="http://localhost:8000/v1"
export OPENAI_API_KEY="dummy-key"
echo 'export OPENAI_BASE_URL="http://localhost:8000/v1"' >> ~/.profile
echo 'export OPENAI_API_KEY="dummy-key"' >> ~/.profile

pnpm openclaw config set agents.defaults.model.primary "minimax/minimax-m2.5"
pnpm openclaw config set agents.defaults.model.fallbacks '["minimax/minimax-m2.1", "minimax/minimax-m2"]'

# 重启 Gateway
echo ""
echo "重启 Gateway..."
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist

echo ""
echo "==================================="
echo "✅ MiniMax 免费版配置完成！"
echo "==================================="
echo ""
echo "配置详情："
echo "- 代理服务: http://localhost:8000"
echo "- 代理 PID: $PROXY_PID"
echo "- 主模型: minimax/minimax-m2.5"
echo "- 备用模型: minimax-m2.1, minimax-m2"
echo "- 费用: 完全免费无限（via Puter.com）"
echo ""
echo "⚠️ 注意："
echo "- 需要保持代理服务运行"
echo "- 如果代理停止，机器人将无法工作"
echo ""
echo "停止代理服务: kill $PROXY_PID"
echo "重启代理服务: cd puter-minimax-proxy && node puter-proxy.js &"
echo ""
echo "请在飞书中向'小龙虾🦞'发送消息测试"
