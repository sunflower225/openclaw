# 国产免费 AI 模型对比（2026）

## 快速总结

| 模型              | 免费额度        | 性能       | 价格（付费后） | 推荐度     |
| ----------------- | --------------- | ---------- | -------------- | ---------- |
| **MiniMax M2.5**  | ✅ 有免费额度   | ⭐⭐⭐⭐⭐ | $0.30/M 输入   | ⭐⭐⭐⭐⭐ |
| **智谱 GLM-4.7**  | ⚠️ 订阅制 $3/月 | ⭐⭐⭐⭐   | $3/月起        | ⭐⭐⭐⭐   |
| **智谱 GLM-4.6V** | ✅ Flash 版免费 | ⭐⭐⭐⭐   | $0.6/M 输入    | ⭐⭐⭐⭐   |
| **Kimi K2.5**     | ❌ 需充值 $1-5  | ⭐⭐⭐⭐   | $0.6/M 输入    | ⭐⭐⭐⭐   |
| **Google Gemini** | ✅ 完全免费     | ⭐⭐⭐⭐   | 免费           | ⭐⭐⭐⭐⭐ |

## 详细分析

### 1. MiniMax M2.5（强烈推荐！）

#### 基本信息

- **发布时间**: 2026 年 2 月
- **性能**: SWE-Bench 80.2%（顶级水平）
- **速度**: 100 tokens/秒（非常快）
- **参数**: MoE 架构，10B 激活参数

#### 免费额度

- ✅ **有免费额度**（官方提供）
- ✅ 某些平台限时免费（如 Kilo.ai）
- ✅ 通过 Puter.com 可以**完全免费无限使用**

#### 价格（付费后）

- **输入**: $0.30 / 百万 tokens
- **输出**: $0.06 / 百万 tokens（带缓存）
- **比 Claude Opus 便宜 92%**
- **速度是 Opus 的 3 倍**

#### 优势

- ✅ 性能顶级（接近 Claude Opus 4.6）
- ✅ 速度极快
- ✅ 价格超便宜
- ✅ 有免费额度
- ✅ 专为 Agent 和代码优化

#### 如何免费使用

**方法 1: 通过 Puter.com（完全免费无限）**

```javascript
// 使用 Puter SDK，完全免费
import puter from "puter";
const response = await puter.ai.chat("你好", { model: "minimax-m2" });
```

**方法 2: 官方 API（有免费额度）**

- 注册：https://www.minimax.io/
- 获取免费额度
- 创建 API key

#### 配置 OpenClaw

```bash
# 设置环境变量
export MINIMAX_API_KEY="你的MiniMax API key"
echo 'export MINIMAX_API_KEY="你的MiniMax API key"' >> ~/.profile

# 配置模型
pnpm openclaw config set agents.defaults.model.primary "minimax/m2.5"

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

---

### 2. 智谱 GLM-4.7（代码专用）

#### 基本信息

- **发布时间**: 2025 年底
- **性能**: SWE-Bench 73.8%, HumanEval 85.2%
- **特点**: 专为代码设计，带推理能力

#### 免费额度

- ⚠️ **不是完全免费**
- 需要订阅 "GLM Coding Plan"
- **价格**: $3/月起（非常便宜）

#### 价格

- **订阅制**: $3/月（基础版）
- 包含 3 倍使用量
- 成本是其他模型的 1/7

#### 优势

- ✅ 专为代码优化
- ✅ 价格超便宜（$3/月）
- ✅ 集成到主流编码工具（Claude Code, Cline 等）
- ✅ 带推理能力

#### 配置 OpenClaw

```bash
# 设置环境变量
export ZHIPU_API_KEY="你的智谱 API key"
echo 'export ZHIPU_API_KEY="你的智谱 API key"' >> ~/.profile

# 配置模型
pnpm openclaw config set agents.defaults.model.primary "zhipu/glm-4.7"

# 重启 Gateway
launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

---

### 3. 智谱 GLM-4.6V（多模态）

#### 基本信息

- **发布时间**: 2024 年
- **特点**: 多模态（文本+图像）
- **开源**: MIT 许可

#### 免费额度

- ✅ **GLM-4.6V Flash 版本免费**
- 标准版需要付费

#### 价格

- **GLM-4.6V**: $0.6 / 百万 tokens（输入）
- **GLM-4.6V Flash**: 免费

#### 优势

- ✅ Flash 版本免费
- ✅ 支持图像理解
- ✅ 原生工具调用
- ✅ MIT 开源

#### 配置 OpenClaw

```bash
# 使用免费的 Flash 版本
export ZHIPU_API_KEY="你的智谱 API key"
echo 'export ZHIPU_API_KEY="你的智谱 API key"' >> ~/.profile

pnpm openclaw config set agents.defaults.model.primary "zhipu/glm-4.6v-flash"

launchctl unload ~/Library/LaunchAgents/ai.openclaw.gateway.plist
launchctl load ~/Library/LaunchAgents/ai.openclaw.gateway.plist
```

---

## 推荐方案

### 方案 1: MiniMax M2.5（最推荐！）

**为什么选择**：

- ✅ 有免费额度
- ✅ 性能顶级（SWE-Bench 80.2%）
- ✅ 速度极快（100 tokens/秒）
- ✅ 付费后也超便宜（$0.30/M）
- ✅ 可以通过 Puter.com 完全免费使用

**适合**：

- 想要顶级性能
- 需要快速响应
- 预算有限

**获取方式**：

1. 官方：https://www.minimax.io/
2. 免费无限：https://developer.puter.com/

---

### 方案 2: 智谱 GLM-4.6V Flash（完全免费）

**为什么选择**：

- ✅ 完全免费
- ✅ 支持图像理解
- ✅ 性能不错
- ✅ 国内访问快

**适合**：

- 需要多模态能力
- 完全不想付费
- 国内用户

**获取方式**：

- 官方：https://open.bigmodel.cn/

---

### 方案 3: Google Gemini 2.0 Flash（完全免费）

**为什么选择**：

- ✅ 完全免费
- ✅ 每天 1500 次请求
- ✅ 性能强
- ✅ 官方支持

**适合**：

- 不想付费
- 需要稳定服务
- 国际用户

**获取方式**：

- 官方：https://aistudio.google.com/

---

## 性能对比

### 代码能力（SWE-Bench）

1. **MiniMax M2.5**: 80.2% ⭐⭐⭐⭐⭐
2. **GLM-4.7**: 73.8% ⭐⭐⭐⭐
3. **Kimi K2.5**: ~70% ⭐⭐⭐⭐
4. **Gemini 2.0 Flash**: ~65% ⭐⭐⭐⭐

### 速度

1. **MiniMax M2.5**: 100 tokens/秒 ⭐⭐⭐⭐⭐
2. **Gemini 2.0 Flash**: 80 tokens/秒 ⭐⭐⭐⭐
3. **GLM-4.7**: 60 tokens/秒 ⭐⭐⭐⭐
4. **Kimi K2.5**: 50 tokens/秒 ⭐⭐⭐

### 价格（每百万 tokens）

1. **Gemini 2.0 Flash**: 免费 ⭐⭐⭐⭐⭐
2. **GLM-4.6V Flash**: 免费 ⭐⭐⭐⭐⭐
3. **MiniMax M2.5**: $0.30 ⭐⭐⭐⭐⭐
4. **GLM-4.7**: $3/月订阅 ⭐⭐⭐⭐
5. **Kimi K2.5**: $0.60 ⭐⭐⭐⭐

### 中文能力

1. **Kimi K2.5**: 优秀 ⭐⭐⭐⭐⭐
2. **GLM-4.7**: 优秀 ⭐⭐⭐⭐⭐
3. **MiniMax M2.5**: 很好 ⭐⭐⭐⭐
4. **Gemini 2.0**: 良好 ⭐⭐⭐

---

## 我的推荐

根据你的需求（飞书聊天机器人，不想用不稳定的服务）：

### 🏆 第一推荐: MiniMax M2.5

- 性能最强
- 有免费额度
- 可以通过 Puter.com 完全免费使用
- 速度最快

### 🥈 第二推荐: Google Gemini 2.0 Flash

- 完全免费
- 稳定可靠
- 每天 1500 次足够用

### 🥉 第三推荐: 智谱 GLM-4.6V Flash

- 完全免费
- 国内访问快
- 支持图像

---

## 快速配置脚本

我可以帮你配置任何一个，你想用哪个？

1. **MiniMax M2.5**（最强，有免费额度）
2. **Google Gemini**（完全免费，稳定）
3. **智谱 GLM-4.6V Flash**（完全免费，国内快）

告诉我你的选择，我立即帮你配置！
