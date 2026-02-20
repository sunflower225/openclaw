#!/bin/bash
# 手动创建 Codex OAuth 认证文件

set -e

echo "==================================="
echo "手动创建 Codex 认证文件"
echo "==================================="
echo ""

# 确保目录存在
mkdir -p ~/.cli-proxy-api
chmod 755 ~/.cli-proxy-api

echo "请按照以下步骤获取 Session Token："
echo ""
echo "1. 在浏览器中访问: https://chatgpt.com"
echo "2. 确保已登录你的 ChatGPT Business 账号"
echo "3. 按 F12 (或 Cmd+Option+I) 打开开发者工具"
echo "4. 进入 Application 标签页"
echo "5. 左侧选择 Cookies → https://chatgpt.com"
echo "6. 找到名为 __Secure-next-auth.session-token 的 Cookie"
echo "7. 复制它的 Value（很长的字符串）"
echo ""
echo "按 Enter 继续..."
read

echo ""
echo "请输入你的 ChatGPT 邮箱地址："
read EMAIL

echo ""
echo "请粘贴 Session Token（从浏览器 Cookie 复制的值）："
read SESSION_TOKEN

# 创建认证文件
cat > ~/.cli-proxy-api/codex-business.json << EOF
{
  "provider": "codex",
  "email": "$EMAIL",
  "session_token": "$SESSION_TOKEN",
  "access_token": "",
  "refresh_token": "",
  "expires_at": "2026-03-16T00:00:00Z",
  "created_at": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
}
EOF

chmod 600 ~/.cli-proxy-api/codex-business.json

echo ""
echo "==================================="
echo "✅ 认证文件创建成功！"
echo "==================================="
echo ""
echo "文件位置: ~/.cli-proxy-api/codex-business.json"
echo ""

# 验证文件
if [ -f ~/.cli-proxy-api/codex-business.json ]; then
    echo "文件内容（已隐藏敏感信息）："
    cat ~/.cli-proxy-api/codex-business.json | jq -r '.email, .provider' 2>/dev/null || cat ~/.cli-proxy-api/codex-business.json | grep -E '"email"|"provider"'
else
    echo "❌ 文件创建失败"
    exit 1
fi

echo ""
echo "下一步："
echo "1. 启动 CLIProxyAPI 服务器"
echo "2. 配置 OpenClaw"
echo "3. 测试飞书机器人"
echo ""
