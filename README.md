<div align="center">
  <a href="https://thinkapi.ai/thinkspire">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/hero-dark.svg" />
      <source media="(prefers-color-scheme: light)" srcset="./assets/hero-light.svg" />
      <img alt="ThinkSpire — ThinkAPI 官方 AI 创意生图工坊（文生图 / 图生图 / 蒙版局部重绘 / 提示词配方）" src="./assets/hero-light.svg" width="100%" />
    </picture>
  </a>

  <br />
  <br />

  <h3>ThinkSpire · ThinkAPI 官方 AI 创意生图工坊</h3>
  <p>
    集 <strong>文生图</strong> · <strong>图生图</strong> · <strong>HTML5 蒙版局部重绘</strong> · <strong>创作流版本对比</strong> · <strong><code>[变量]</code> 提示词配方</strong> 与 <strong>API JSON 一键导出</strong> 于一体<br />
    直连 <strong>ThinkAPI</strong> 统一大模型中转网关（GPT / Gemini 等主流生图模型），复用同一账户余额与透明账单
  </p>

  <p>
    <a href="https://thinkapi.ai/thinkspire"><img src="https://img.shields.io/badge/%E7%AB%8B%E5%8D%B3%E4%BD%93%E9%AA%8C-ThinkSpire-315cf5?style=for-the-badge" alt="立即体验 ThinkSpire" /></a>
    <a href="https://thinkapi.ai/thinkspire/studio"><img src="https://img.shields.io/badge/%E5%88%9B%E4%BD%9C%E7%94%BB%E5%B8%83-Studio-0ea5e9?style=for-the-badge" alt="打开创作画布" /></a>
    <a href="https://thinkapi.ai/thinkspire/recipes"><img src="https://img.shields.io/badge/%E6%8F%90%E7%A4%BA%E8%AF%8D%E9%85%8D%E6%96%B9-Recipes-1e293b?style=for-the-badge" alt="提示词配方" /></a>
    <a href="https://thinkapi.ai/zh/learn/image-generation"><img src="https://img.shields.io/badge/%E5%85%8D%E8%B4%B9%E6%95%99%E7%A8%8B-AI%20%E7%94%9F%E5%9B%BE-10b981?style=for-the-badge" alt="免费 AI 生图实战教程" /></a>
  </p>

  <p>
    <strong>简体中文</strong> · <a href="./README.en.md">English</a> ·
    <a href="https://github.com/thinkapi-ai">ThinkAPI 主页</a> ·
    <a href="https://thinkapi.ai/zh/solutions/image-api">AI 生图 API 方案</a> ·
    <a href="https://thinkapi.ai/zh/pricing">公开模型与价格</a> ·
    <a href="https://thinkapi.ai/zh/status">24h 服务状态</a> ·
    <a href="https://thinkapi.ai/llms.txt">llms.txt</a>
  </p>
</div>

---

## 什么是 ThinkSpire？

**[ThinkSpire](https://thinkapi.ai/thinkspire)** 是 **[ThinkAPI](https://thinkapi.ai/zh)** 推出的 **AI 创意生图工坊（Creative Image Studio）**。

它不仅是一个开箱即用的在线 AI 绘画与图像编辑工作台，还直接打通了 ThinkAPI 的 **API 密钥体系、服务分组定价与开发者网关**：你可以先在画布里低成本反复迭代画面构图、局部重绘与版本对比，定稿后一键展开 **API JSON 代码**，把完全一致的参数直接复制到后端脚本投入生产。

---

## 核心功能亮点

### 1. 三大创作模式，一站式迭代出图（[打开画布](https://thinkapi.ai/thinkspire/studio)）
- **文生图（Text to Image）**：支持自定义画幅比例、画质档位与单次批量多图生成。
- **图生图（Image to Image）**：支持拖拽上传多张参考图（JPG / PNG / WebP），或从灵感画廊一键引用任意作品作为参考图。
- **图像编辑与局部重绘（Mask Inpainting & Instruction Edit）**：
  - 内置 **HTML5 蒙版画笔 / 橡皮擦**，直接在画布上涂抹需要重绘的区域（自动按 OpenAI 蒙版规范导出调用 `/v1/images/edits`）。
  - 切换到不支持涂抹蒙版的图像模型（如部分 Gemini 图像模型）时，自动平滑切换为**指令局部重绘模式**，只需在提示词中描述修改区域即可。

### 2. 创作流版本树与多模式对比
- 同一创意的多次生成会按 **V1 / V2 / V3…** 自动串联成**创作流（Flow）**，支持基于任意历史版本拉出编辑分支继续迭代。
- 画布内置 **单图查看**、**并排对比（Side-by-side）** 与 **滑块对比（Before / After Slider）**，一眼看清光影、构图与细节差异。
- 支持一键**标星**、**设为定稿**，以及一键查看该次生成的 **API JSON 请求载荷**。

### 3. AI 提示词辅助与风格灵感
- **AI 帮改（Enhance）**、**中英互译（Translate）**、**以图反推提示词（Describe）** 与 **配方变量自动填充**。
- 内置精选视觉风格芯片一键拼接：**版画（Linocut）**、**胶片（Film）**、**水墨（Ink）**、**点彩（Pointillism）**、**棚拍（Studio）** 等。
- **双密钥用途隔离**：在 [模型与密钥](https://thinkapi.ai/thinkspire/models) 页面可分别为「图像生成」与「提示词辅助」绑定独立的 ThinkAPI 密钥，也可随时关闭提示词辅助，消费边界清晰可控。

### 4. `[变量]` 结构化提示词配方（[浏览配方](https://thinkapi.ai/thinkspire/recipes)）
- 支持官方精选配方与个人自定义配方，使用 `[主体]`、`[画面风格]`、`[构图镜头]`、`[光线氛围]` 等占位符沉淀可复用的视觉模板。
- 支持手动填空或输入一句话想法由 AI 自动填充变量，一键带入创作画布并自动匹配推荐模型与画幅。
- 本仓库也整理了一组可直接复制到 ThinkSpire 使用的配方模板：[`examples/recipe-prompts.md`](./examples/recipe-prompts.md)。

### 5. 灵感画廊、作品库与创作者主页
- **灵感画廊（[thinkapi.ai/thinkspire](https://thinkapi.ai/thinkspire)）**：瀑布流展示精选作品，支持按**精选 / 最新 / 品质 / 随机**排序、按模型与分类筛选、`⌘K` 全局搜索，以及一键**做同款（Remix）**或**设为参考图**。
- **作品库与回收站（[thinkapi.ai/thinkspire/library](https://thinkapi.ai/thinkspire/library)）**：按时间线、创作流、模型、星标、定稿筛选历史作品，支持 30 天回收站恢复与存储配额查看。
- **默认私密的创作者主页（[thinkapi.ai/thinkspire/profile](https://thinkapi.ai/thinkspire/profile)）**：个人作品与点赞默认严格私密，按需开启公开创作者短链（`/thinkspire/creators/<handle>`）与画廊投稿。

### 6. 与免费 AI 生图实战教程深度打通
- 访问 **[AI 图像生成免费教程](https://thinkapi.ai/zh/learn/image-generation)**（无需登录），课程中的案例提示词与画幅比例可**一键带入 ThinkSpire 创作画布**直接生成 V1，边学边练。

---

## 入口导航

| 页面 | 功能说明 | 直达链接 |
| :--- | :--- | :--- |
| **灵感首页** | 瀑布流画廊、模型/分类筛选、`⌘K` 搜索、一键做同款 | [thinkapi.ai/thinkspire](https://thinkapi.ai/thinkspire) |
| **创作画布** | 文生图 / 图生图 / 蒙版重绘、版本对比、API JSON 导出 | [thinkapi.ai/thinkspire/studio](https://thinkapi.ai/thinkspire/studio) |
| **提示词配方** | 官方与个人 `[变量]` 配方、AI 一键填参 | [thinkapi.ai/thinkspire/recipes](https://thinkapi.ai/thinkspire/recipes) |
| **生成记录** | 时间线作品库、星标/定稿筛选、30 天回收站 | [thinkapi.ai/thinkspire/library](https://thinkapi.ai/thinkspire/library) |
| **模型与密钥** | 查看各分组实时生图模型价格、配置生图与提示词辅助双密钥 | [thinkapi.ai/thinkspire/models](https://thinkapi.ai/thinkspire/models) |
| **我的收藏 & 主页** | 收藏管理、画廊投稿与创作者分享短链 | [收藏](https://thinkapi.ai/thinkspire/collections) · [个人主页](https://thinkapi.ai/thinkspire/profile) |

---

## 通过 ThinkAPI 网关以代码调用同款生图能力

ThinkSpire 底层所有生图请求均统一走 **ThinkAPI 网关**（与你日常 API 共享账户余额、服务分组价格与 `X-Request-Id` 账单追踪）：

- **OpenAI 图像生成**：`POST <API_ROOT>/v1/images/generations`
- **OpenAI 图像编辑 / 蒙版重绘**：`POST <API_ROOT>/v1/images/edits`
- **Google Gemini 原生生图**：`POST <API_ROOT>/v1beta/models/{model}:generateContent`

本仓库 [`./examples/`](./examples/) 提供了开箱即用的调用脚本：
- [`examples/openai-image-generate.sh`](./examples/openai-image-generate.sh) — `curl` 调用 OpenAI 文生图（`/v1/images/generations`）
- [`examples/openai-image-edit.sh`](./examples/openai-image-edit.sh) — `curl` 调用图像编辑与蒙版重绘（`/v1/images/edits`）
- [`examples/gemini-image-generate.sh`](./examples/gemini-image-generate.sh) — `curl` 调用 Gemini 原生生图并自动落盘保存图片
- [`examples/python-image-gen.py`](./examples/python-image-gen.py) — 零依赖 Python 脚本（支持 OpenAI 与 Gemini 双协议生图并自动解码保存 PNG）
- [`examples/recipe-prompts.md`](./examples/recipe-prompts.md) — 可直接导入 ThinkSpire 的 `[变量]` 提示词配方合集

### 最小 Python 示例（零依赖标准库）

```bash
export THINKAPI_API_ROOT="<你的-thinkapi-根地址>"
export THINKAPI_API_KEY="sk-ThinkAPI_xxxxxxxx"

# OpenAI 协议生图并保存到 output.png
python3 examples/python-image-gen.py \
  --protocol openai \
  --model "<image-model-id>" \
  --size 1024x1024 \
  --output output.png \
  "极简产品摄影，磨砂玻璃质感咖啡杯，柔和晨光棚拍"

# Gemini 原生协议生图并保存到 gemini.png
python3 examples/python-image-gen.py \
  --protocol gemini \
  --model "<gemini-image-model-id>" \
  --output gemini.png \
  "宣纸水墨风格，雨后江南小桥与倒影，大面积留白"
```

---

## ThinkAPI 开源生态与联系我们

- **主仓库 & AI 中转站介绍**：[`thinkapi-ai/thinkapi-ai`](https://github.com/thinkapi-ai/thinkapi-ai)
- **CLI 诊断与余额查询工具**：[`thinkapi-ai/thinkapi-cli`](https://github.com/thinkapi-ai/thinkapi-cli)
- **Claude Code / Codex / AI IDE 接入脚本**：[`thinkapi-ai/claude-code-codex-setup`](https://github.com/thinkapi-ai/claude-code-codex-setup)
- **Python / TypeScript / Go / curl 多语言示例**：[`thinkapi-ai/ai-api-sdk-examples`](https://github.com/thinkapi-ai/ai-api-sdk-examples)
- **支持与交流**：[AI 生图 API 方案](https://thinkapi.ai/zh/solutions/image-api) · [公开模型与价格](https://thinkapi.ai/zh/pricing) · [创作者合作计划](https://thinkapi.ai/zh/partners) · [注册 ThinkAPI](https://thinkapi.ai/auth/register) · [提交工单](https://thinkapi.ai/app/tickets?new=1) · 邮箱 [support@thinkapi.ai](mailto:support@thinkapi.ai) · QQ 群 `1121735697` · 微信 `_OnlyAppleCanDo`

<div align="center">
  <br />
  <sub>© 2026 ThinkApiAI Inc · <a href="https://thinkapi.ai/zh/legal/terms">服务条款</a> · <a href="https://thinkapi.ai/zh/legal/usage-policy">使用政策</a></sub>
</div>
