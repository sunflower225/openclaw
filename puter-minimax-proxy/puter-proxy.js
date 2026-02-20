import { puter } from "@heyputer/puter.js";
import express from "express";

const app = express();
app.use(express.json());

// 模型映射：OpenClaw 模型名 -> Puter 模型名
const modelMap = {
  "gpt-4o": "minimax/minimax-m2.5",
  "gpt-4": "minimax/minimax-m2.5",
  "gpt-3.5-turbo": "minimax/minimax-m2.1",
  "minimax-m2.5": "minimax/minimax-m2.5",
  "minimax-m2.1": "minimax/minimax-m2.1",
  "minimax-m2": "minimax/minimax-m2",
};

// OpenAI 兼容的 API 端点
app.post("/v1/chat/completions", async (req, res) => {
  try {
    const { messages, model: requestModel = "gpt-4o", stream = false } = req.body;

    // 映射模型名称
    const puterModel = modelMap[requestModel] || "minimax/minimax-m2.5";

    // 提取最后一条用户消息
    const lastMessage = messages[messages.length - 1];
    const prompt = lastMessage.content;

    console.log(
      `[${new Date().toISOString()}] Request: model=${requestModel} -> ${puterModel}, prompt=${prompt.substring(0, 50)}...`,
    );

    if (stream) {
      // 流式响应
      res.setHeader("Content-Type", "text/event-stream");
      res.setHeader("Cache-Control", "no-cache");
      res.setHeader("Connection", "keep-alive");

      const response = await puter.ai.chat(prompt, { model: puterModel, stream: true });

      for await (const part of response) {
        const chunk = {
          id: "chatcmpl-" + Date.now(),
          object: "chat.completion.chunk",
          created: Math.floor(Date.now() / 1000),
          model: requestModel,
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
      const response = await puter.ai.chat(prompt, { model: puterModel });

      // 确保 response 是字符串
      const responseText = typeof response === "string" ? response : JSON.stringify(response);

      console.log(`[${new Date().toISOString()}] Response: ${responseText.substring(0, 100)}...`);

      res.json({
        id: "chatcmpl-" + Date.now(),
        object: "chat.completion",
        created: Math.floor(Date.now() / 1000),
        model: requestModel,
        choices: [
          {
            index: 0,
            message: {
              role: "assistant",
              content: responseText,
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
      { id: "gpt-4o", object: "model", created: Date.now(), owned_by: "minimax" },
      { id: "gpt-4", object: "model", created: Date.now(), owned_by: "minimax" },
      { id: "gpt-3.5-turbo", object: "model", created: Date.now(), owned_by: "minimax" },
      { id: "minimax-m2.5", object: "model", created: Date.now(), owned_by: "minimax" },
      { id: "minimax-m2.1", object: "model", created: Date.now(), owned_by: "minimax" },
      { id: "minimax-m2", object: "model", created: Date.now(), owned_by: "minimax" },
    ],
  });
});

// 健康检查
app.get("/health", (req, res) => {
  res.json({ status: "ok", service: "puter-minimax-proxy" });
});

const PORT = process.env.PORT || 8000;
app.listen(PORT, () => {
  console.log(`✅ Puter MiniMax Proxy running on http://localhost:${PORT}`);
  console.log(`   Models: minimax-m2.5, minimax-m2.1, minimax-m2, minimax-m1, minimax-01`);
  console.log(`   Completely FREE and UNLIMITED via Puter.com`);
});
