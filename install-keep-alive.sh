#!/bin/bash
# 安装保持网络活跃服务

echo "📦 安装保持网络活跃服务..."

# 复制脚本到用户目录
cp keep-network-alive.sh ~/keep-network-alive.sh
chmod +x ~/keep-network-alive.sh

# 创建 LaunchAgent
cat > ~/Library/LaunchAgents/com.user.keep-network-alive.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.user.keep-network-alive</string>
    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>/Users/muheng/keep-network-alive.sh</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>/tmp/keep-network-alive.log</string>
    <key>StandardErrorPath</key>
    <string>/tmp/keep-network-alive.err.log</string>
</dict>
</plist>
EOF

# 加载服务
launchctl load ~/Library/LaunchAgents/com.user.keep-network-alive.plist

echo "✅ 安装完成！"
echo ""
echo "服务已启动，将每5分钟 ping 一次网络以保持连接活跃。"
echo ""
echo "管理命令："
echo "  查看状态: launchctl list | grep keep-network-alive"
echo "  停止服务: launchctl unload ~/Library/LaunchAgents/com.user.keep-network-alive.plist"
echo "  启动服务: launchctl load ~/Library/LaunchAgents/com.user.keep-network-alive.plist"
echo "  查看日志: tail -f /tmp/keep-network-alive.log"
