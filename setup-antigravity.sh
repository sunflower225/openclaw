#!/bin/bash

# Google Antigravity 快速配置脚本

set -e

echo "🌐 Google Antigravity 配置脚本"
echo "================================"
echo ""

# 检查是否在正确的目录
if [ ! -f "package.json" ]; then
    echo "❌ 错误：请在 openclaw 项目根目录运行此脚本"
    exit 1
fi

echo "📋 步骤 1/4: 启用 Google Antigravity 插件"
echo ""

# 检查插件是否已启用
if pnpm openclaw plugins list 2>/dev/null | grep -q "google-antigravity-auth.*enabled"; then
    echo "✅ Google Antigravity 插件已启用"
else
    echo "📦 启用 Google Antigravity 插件..."
    pnpm openclaw plugins enable google-antigravity-auth
    echo "✅ 插件已启用"
fi

echo ""
echo "📋 步骤 2/4: OAuth 认证"
echo ""
echo "即将打开浏览器进行 Google OAuth 认证..."
echo "请在浏览器中："
echo "  1. 选择你的 Google 账号"
echo "  2. 授权 OpenClaw 访问 Google Cloud"
echo "  3. 等待认证完成"
echo ""
read -p "按 Enter 继续..." 

# 执行 OAuth 认证
pnpm openclaw models auth login --provider google-antigravity --set-default

echo ""
echo "📋 步骤 3/4: 验证认证状态"
echo ""

# 验证认证
if pnpm openclaw models auth list 2>/dev/null | grep -q "google-antigravity"; then
    echo "✅ Google Antigravity 认证成功"
else
    echo "⚠️  认证可能未成功，请检查"
    echo ""
    read -p "是否继续？(y/n): " continue_choice
    if [ "$continue_choice" != "y" ] && [ "$continue_choice" != "Y" ]; then
        echo "已取消配置"
        exit 0
    fi
fi

echo ""
echo "📋 步骤 4/4: 配置模型"
echo ""

CONFIG_FILE="$HOME/.openclaw/openclaw.json"

# 检查配置文件是否存在
if [ ! -f "$CONFIG_FILE" ]; then
    echo "⚠️  配置文件不存在，将创建新配置"
    mkdir -p "$HOME/.openclaw"
    
    # 创建基础配置
    cat > "$CONFIG_FILE" << 'EOF'
{
  "agent": {
    "model": "google-antigravity/gemini-3-flash"
  }
}
EOF
    echo "✅ 已创建配置文件：$CONFIG_FILE"
else
    echo "ℹ️  配置文件已存在：$CONFIG_FILE"
    echo ""
    echo "请手动编辑配置文件，设置模型为："
    echo "  \"model\": \"google-antigravity/gemini-3-flash\""
    echo ""
    echo "或者使用以下命令查看可用模型："
    echo "  pnpm openclaw models list"
fi

echo ""
echo "================================"
echo "✅ Google Antigravity 配置完成！"
echo "================================"
echo ""
echo "📚 可用的 Gemini 模型（推荐）："
echo "  - google-antigravity/gemini-3-flash       (快速，推荐)"
echo "  - google-antigravity/gemini-3-pro         (标准)"
echo "  - google-antigravity/gemini-3-pro-high    (高质量)"
echo ""
echo "📚 可用的 Claude 模型："
echo "  - google-antigravity/claude-opus-4-6      (最强大)"
echo "  - google-antigravity/claude-sonnet-4-5    (平衡)"
echo ""
echo "🚀 下一步："
echo "  1. 查看配置：cat $CONFIG_FILE"
echo "  2. 查看可用模型：pnpm openclaw models list"
echo "  3. 启动 Gateway：pnpm openclaw gateway"
echo "  4. 或使用启动脚本：./start-feishu.sh"
echo ""
echo "📖 详细文档："
echo "  - GOOGLE_ANTIGRAVITY_SETUP_CN.md"
echo "  - QUICK_REFERENCE_CN.md"
echo ""
echo "💡 提示："
echo "  - 在飞书中发送 /status 查看当前模型"
echo "  - 在飞书中发送 /model <模型名> 切换模型"
echo "  - 使用 Gemini Flash 可以最大化免费配额"
echo ""
