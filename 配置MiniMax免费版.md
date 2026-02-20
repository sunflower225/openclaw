# 配置 MiniMax 免费版（通过 Puter.com）

## Puter.com 免费方案

Puter.com 提供**完全免费无限**的 MiniMax API 访问：

- ✅ 完全免费
- ✅ 无需 API key
- ✅ 无使用限制
- ✅ 支持所有 MiniMax 模型（M2.5, M2.1, M2, M1, 01）

## 问题

Puter.js 是为前端 JavaScript 设计的，不能直接用于 OpenClaw（Node.js 后端）。

## 解决方案

我们有两个选择：

### 方案 1: 使用 MiniMax 官方 API（推荐）

MiniMax 官方提供免费额度，而且付费后也很便宜。

#### 获取 API Key

1. 访问 MiniMax 开放平台：

   ```
   https://www.minimax.io/
   ```

2. 注册账户（手机号或邮箱）

3. 获取免费额度（新用户通常有试用额度）

4. 创建 API key

#### 配置 OpenClaw

```bash
# 设置环境变量
export MINIMAX_API_KEY="你的MiniMax API key"
echo 'export MINIMAX_API_KEY="你的MiniMax API key"' >> ~/.profile

# 配置模型
cd /Users/muheng/workspace/openclaw
pnpm openclaw config set agents.defaults.model.primary "minimax/minimax-m2.5"
pnpm openclaw config set agents.defaults.model.fallbacks '["minimax/minimax-m2.1", "minimax/minimax-m2"]'

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

---

### 方案 2: 创建 Puter.js 代理服务

如果你想使用 Puter.com 的完全免费服务，我们可以创建一个简单的代理服务。

#### 创建代理服务

```javascript
// 文件名：puter-proxy.js
import express from "express";
import { puter } from "@heyputer/puter.js";

const app = express();
app.use(express.json());

// OpenAI 兼容的 API 端点
app.post("/v1/chat/completions", async (req, res) => {
  try {
    const {
      messages,
      model = "minimax/minimax-m2.5",
      stream = false,
    } = req.body;

    // 提取最后一条用户消息
    const lastMessage = messages[messages.length - 1];
    const prompt = lastMessage.content;

    if (stream) {
      // 流式响应
      res.setHeader("Content-Type", "text/event-stream");
      res.setHeader("Cache-Control", "no-cache");
      res.setHeader("Connection", "keep-alive");

      const response = await puter.ai.chat(prompt, { model, stream: true });

      for await (const part of response) {
        const chunk = {
          id: "chatcmpl-" + Date.now(),
          object: "chat.completion.chunk",
          created: Math.floor(Date.now() / 1000),
          model: model,
          choices: [
            {
              index: 0,
              delta: { content: part?.text || "" },
              finish_reason: null,
            },
          ],
        };
        res.write(`data: ${JSON.stringify(chunk)}\n\n`);
      }

      res.write("data: [DONE]\n\n");
      res.end();
    } else {
      // 非流式响应
      const response = await puter.ai.chat(prompt, { model });

      res.json({
        id: "chatcmpl-" + Date.now(),
        object: "chat.completion",
        created: Math.floor(Date.now() / 1000),
        model: model,
        choices: [
          {
            index: 0,
            message: {
              role: "assistant",
              content: response,
            },
            finish_reason: "stop",
          },
        ],
        usage: {
          prompt_tokens: 0,
          completion_tokens: 0,
          total_tokens: 0,
        },
      });
    }
  } catch (error) {
    console.error("Error:", error);
    res.status(500).json({ error: error.message });
  }
});

// 模型列表端点
app.get("/v1/models", (req, res) => {
  res.json({
    object: "list",
    data: [
      {
        id: "minimax/minimax-m2.5",
        object: "model",
        created: Date.now(),
        owned_by: "minimax",
      },
      {
        id: "minimax/minimax-m2.1",
        object: "model",
        created: Date.now(),
        owned_by: "minimax",
      },
      {
        id: "minimax/minimax-m2",
        object: "model",
        created: Date.now(),
        owned_by: "minimax",
      },
      {
        id: "minimax/minimax-m1",
        object: "model",
        created: Date.now(),
        owned_by: "minimax",
      },
      {
        id: "minimax/minimax-01",
        object: "model",
        created: Date.now(),
        owned_by: "minimax",
      },
    ],
  });
});

const PORT = process.env.PORT || 8000;
app.listen(PORT, () => {
  console.log(`Puter MiniMax Proxy running on http://localhost:${PORT}`);
});
```

#### 安装依赖

```bash
# 创建项目目录
mkdir puter-minimax-proxy
cd puter-minimax-proxy

# 初始化项目
npm init -y

# 安装依赖
npm install express @heyputer/puter.js

# 复制上面的代码到 puter-proxy.js
```

#### 启动代理服务

```bash
# 启动服务
node puter-proxy.js

# 或使用 PM2 保持运行
npm install -g pm2
pm2 start puter-proxy.js --name puter-minimax
pm2 save
```

#### 配置 OpenClaw

```bash
# 设置 API 端点为本地代理
export OPENAI_BASE_URL="http://localhost:8000/v1"
export OPENAI_API_KEY="dummy-key"  # Puter 不需要 key
echo 'export OPENAI_BASE_URL="http://localhost:8000/v1"' >> ~/.profile
echo 'export OPENAI_API_KEY="dummy-key"' >> ~/.profile

# 配置模型
cd /Users/muheng/workspace/openclaw
pnpm openclaw config set agents.defaults.model.primary "minimax/minimax-m2.5"
pnpm openclaw config set agents.defaults.model.fallbacks '["minimax/minimax-m2.1"]'

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

---

## 推荐方案

### 🏆 方案 1: MiniMax 官方 API（推荐）

**优势**：

- ✅ 简单直接
- ✅ 有免费额度
- ✅ 付费后也很便宜（$0.30/M）
- ✅ 官方支持，稳定可靠

**劣势**：

- ⚠️ 免费额度用完后需要付费（但很便宜）

### 方案 2: Puter.js 代理（完全免费）

**优势**：

- ✅ 完全免费无限
- ✅ 无需 API key
- ✅ 无使用限制

**劣势**：

- ⚠️ 需要运行代理服务
- ⚠️ 依赖第三方服务（Puter.com）
- ⚠️ 可能不如官方 API 稳定

---

## 我的建议

**先试方案 1（官方 API）**：

1. 注册 MiniMax 账户
2. 使用免费额度测试
3. 如果免费额度够用，就继续用
4. 如果不够，付费也很便宜（$0.30/M，比 OpenAI 便宜 10 倍）

**如果想完全免费，再试方案 2（Puter 代理）**：

1. 创建代理服务
2. 配置 OpenClaw 使用代理
3. 享受完全免费的 MiniMax M2.5

---

## 快速开始

你想用哪个方案？

1. **方案 1: MiniMax 官方 API**（推荐，简单）
2. **方案 2: Puter.js 代理**（完全免费，需要代理）

告诉我你的选择，我帮你配置！
