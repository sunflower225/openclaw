#!/bin/bash

# 更新 OpenClaw 配置以添加飞书支持

set -e

echo "🔧 OpenClaw 飞书配置更新脚本"
echo "================================"
echo ""

CONFIG_FILE="$HOME/.openclaw/openclaw.json"

# 检查配置文件是否存在
if [ ! -f "$CONFIG_FILE" ]; then
    echo "❌ 错误：配置文件不存在：$CONFIG_FILE"
    exit 1
fi

echo "📋 当前配置文件：$CONFIG_FILE"
echo ""

# 备份配置文件
BACKUP_FILE="$CONFIG_FILE.backup.$(date +%Y%m%d_%H%M%S)"
cp "$CONFIG_FILE" "$BACKUP_FILE"
echo "✅ 已备份配置文件到：$BACKUP_FILE"
echo ""

# 获取飞书凭证
echo "📝 请输入飞书应用凭证"
echo "（在飞书开放平台 https://open.feishu.cn/app 获取）"
echo ""

read -p "飞书 App ID (格式: cli_xxx): " FEISHU_APP_ID
read -p "飞书 App Secret: " FEISHU_APP_SECRET
read -p "机器人名称 (例如: AI 助手): " BOT_NAME

if [ -z "$FEISHU_APP_ID" ] || [ -z "$FEISHU_APP_SECRET" ]; then
    echo "❌ 错误：App ID 和 App Secret 不能为空"
    exit 1
fi

if [ -z "$BOT_NAME" ]; then
    BOT_NAME="AI 助手"
fi

echo ""
echo "📝 配置信息："
echo "  App ID: $FEISHU_APP_ID"
echo "  App Secret: ********"
echo "  机器人名称: $BOT_NAME"
echo ""

# 使用 Python 或 Node.js 更新 JSON
# 这里我们使用一个简单的方法：使用 jq 或手动编辑

if command -v jq &> /dev/null; then
    echo "✅ 检测到 jq，使用 jq 更新配置"
    
    # 使用 jq 添加 channels 配置
    jq --arg appId "$FEISHU_APP_ID" \
       --arg appSecret "$FEISHU_APP_SECRET" \
       --arg botName "$BOT_NAME" \
       '.channels = {
         "feishu": {
           "enabled": true,
           "dmPolicy": "pairing",
           "groupPolicy": "open",
           "streaming": true,
           "blockStreaming": true,
           "accounts": {
             "main": {
               "appId": $appId,
               "appSecret": $appSecret,
               "botName": $botName
             }
           }
         }
       }' "$CONFIG_FILE" > "$CONFIG_FILE.tmp" && mv "$CONFIG_FILE.tmp" "$CONFIG_FILE"
    
    echo "✅ 配置已更新"
else
    echo "⚠️  未检测到 jq，请手动编辑配置文件"
    echo ""
    echo "请在配置文件中添加以下内容："
    echo ""
    cat << EOF
  "channels": {
    "feishu": {
      "enabled": true,
      "dmPolicy": "pairing",
      "groupPolicy": "open",
      "streaming": true,
      "blockStreaming": true,
      "accounts": {
        "main": {
          "appId": "$FEISHU_APP_ID",
          "appSecret": "$FEISHU_APP_SECRET",
          "botName": "$BOT_NAME"
        }
      }
    }
  }
EOF
    echo ""
    echo "配置文件位置：$CONFIG_FILE"
    exit 0
fi

echo ""
echo "================================"
echo "✅ 飞书配置完成！"
echo "================================"
echo ""
echo "🚀 下一步："
echo "  1. 在飞书开放平台完成应用配置"
echo "     - 配置权限（参考 FEISHU_SETUP_CN.md）"
echo "     - 启用机器人"
echo "     - 发布应用"
echo ""
echo "  2. 启动 Gateway"
echo "     ./start-feishu.sh"
echo "     或"
echo "     pnpm openclaw gateway"
echo ""
echo "  3. 在飞书开放平台配置事件订阅"
echo "     - 选择「使用长连接接收事件」"
echo "     - 添加事件：im.message.receive_v1"
echo ""
echo "  4. 在飞书中测试"
echo "     - 找到你的机器人"
echo "     - 发送消息"
echo "     - 批准配对：pnpm openclaw pairing approve feishu <配对码>"
echo ""
echo "📖 详细文档：FEISHU_SETUP_CN.md"
echo ""
