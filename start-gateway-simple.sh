#!/bin/bash

# 简单的 Gateway 启动脚本（前台运行）

echo "🚀 启动 OpenClaw Gateway"
echo "================================"
echo ""
echo "提示："
echo "  - 按 Ctrl+C 停止"
echo "  - Gateway 将在前台运行，你可以看到所有日志"
echo "  - 在另一个终端窗口中批准配对：pnpm openclaw pairing approve feishu <配对码>"
echo ""
echo "================================"
echo ""

# 启动 Gateway
pnpm openclaw gateway
