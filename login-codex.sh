#!/bin/bash
# 登录 OpenAI Codex OAuth

set -e

echo "==================================="
echo "OpenAI Codex OAuth 登录"
echo "==================================="
echo ""

cd /Users/muheng/workspace/openclaw/CLIProxyAPI

echo "准备启动 OAuth 登录流程..."
echo ""
echo "⚠️  注意事项："
echo "1. 会自动打开浏览器"
echo "2. 请使用你的 ChatGPT Business 账号登录"
echo "3. 授权后会自动保存认证信息"
echo ""
echo "按 Enter 继续..."
read

# 运行 Codex OAuth 登录
./cliproxyapi -codex-login -config config.yaml

echo ""
echo "==================================="
echo "✅ OAuth 登录完成！"
echo "==================================="
echo ""

# 检查认证文件
if [ -d ~/.cli-proxy-api ]; then
    echo "认证文件："
    ls -la ~/.cli-proxy-api/*.json 2>/dev/null || echo "  (未找到认证文件)"
else
    echo "⚠️  认证目录不存在"
fi

echo ""
echo "下一步："
echo "1. 重启 CLIProxyAPI（如果正在运行）"
echo "2. 配置 OpenClaw"
echo "3. 测试飞书机器人"
echo ""
