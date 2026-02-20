#!/bin/bash
cd /Users/muheng/workspace/openclaw
pnpm openclaw config set agents.defaults.model.primary "openai/gpt-5.2-codex"
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
sleep 2
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
echo "✅ 已切换到 GPT-5.2 Codex (代码模式)"
