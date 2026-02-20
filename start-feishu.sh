#!/bin/bash

# OpenClaw 飞书机器人快速启动脚本

set -e

echo "🦞 OpenClaw 飞书机器人启动脚本"
echo "================================"
echo ""

# 检查是否在正确的目录
if [ ! -f "package.json" ]; then
    echo "❌ 错误：请在 openclaw 项目根目录运行此脚本"
    exit 1
fi

# 检查 Node.js 版本
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 22 ]; then
    echo "❌ 错误：需要 Node.js 22 或更高版本"
    echo "   当前版本：$(node -v)"
    exit 1
fi

echo "✅ Node.js 版本检查通过：$(node -v)"

# 检查是否已构建
if [ ! -d "dist" ]; then
    echo "📦 项目尚未构建，开始构建..."
    pnpm build
    echo "✅ 构建完成"
else
    echo "✅ 项目已构建"
fi

# 检查飞书插件是否已安装
echo ""
echo "📋 检查飞书插件..."
if pnpm openclaw plugins list 2>/dev/null | grep -q "feishu"; then
    echo "✅ 飞书插件已安装"
else
    echo "📦 安装飞书插件..."
    pnpm openclaw plugins install ./extensions/feishu
    echo "✅ 飞书插件安装完成"
fi

# 检查配置文件
echo ""
echo "📋 检查配置..."
CONFIG_FILE="$HOME/.openclaw/openclaw.json"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "⚠️  配置文件不存在"
    echo ""
    echo "请选择配置方式："
    echo "1) 使用向导配置（推荐）"
    echo "2) 手动创建配置文件"
    echo "3) 跳过配置检查"
    read -p "请选择 [1-3]: " choice
    
    case $choice in
        1)
            echo ""
            echo "启动配置向导..."
            pnpm openclaw channels add
            ;;
        2)
            echo ""
            echo "请按照 FEISHU_SETUP_CN.md 中的说明手动创建配置文件"
            echo "配置文件路径：$CONFIG_FILE"
            exit 0
            ;;
        3)
            echo "⚠️  跳过配置检查，继续启动..."
            ;;
        *)
            echo "❌ 无效选择"
            exit 1
            ;;
    esac
else
    echo "✅ 配置文件存在：$CONFIG_FILE"
fi

# 检查 AI 模型配置
echo ""
echo "📋 检查 AI 模型配置..."
if [ -z "$ANTHROPIC_API_KEY" ] && [ -z "$OPENAI_API_KEY" ]; then
    echo "⚠️  未检测到 AI 模型 API 密钥"
    echo ""
    echo "请设置以下环境变量之一："
    echo "  export ANTHROPIC_API_KEY='sk-ant-你的密钥'"
    echo "  export OPENAI_API_KEY='sk-你的密钥'"
    echo ""
    read -p "是否继续启动？(y/n): " continue_choice
    if [ "$continue_choice" != "y" ] && [ "$continue_choice" != "Y" ]; then
        echo "已取消启动"
        exit 0
    fi
else
    if [ -n "$ANTHROPIC_API_KEY" ]; then
        echo "✅ 检测到 Anthropic API 密钥"
    fi
    if [ -n "$OPENAI_API_KEY" ]; then
        echo "✅ 检测到 OpenAI API 密钥"
    fi
fi

# 启动 Gateway
echo ""
echo "🚀 启动 OpenClaw Gateway..."
echo ""
echo "提示："
echo "  - 按 Ctrl+C 停止 Gateway"
echo "  - 查看日志：pnpm openclaw logs --follow"
echo "  - 查看状态：pnpm openclaw gateway status"
echo "  - 批准配对：pnpm openclaw pairing approve feishu <配对码>"
echo ""
echo "================================"
echo ""

# 启动 Gateway
pnpm openclaw gateway
