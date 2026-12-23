<div align="center">
  <a href="https://thinkapi.ai/thinkspire">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/hero-dark.svg" />
      <source media="(prefers-color-scheme: light)" srcset="./assets/hero-light.svg" />
      <img alt="ThinkSpire — AI Creative Image Studio powered by ThinkAPI" src="./assets/hero-light.svg" width="100%" />
    </picture>
  </a>

  <br />
  <br />

  <h3>ThinkSpire · AI Creative Image Studio by ThinkAPI</h3>
  <p>
    <strong>Text-to-Image</strong> · <strong>Image-to-Image</strong> · <strong>HTML5 Mask Inpainting</strong> · <strong>Version Tree Compare</strong> · <strong><code>[Variable]</code> Prompt Recipes</strong> · <strong>1-Click API JSON</strong><br />
    Powered by the unified <strong>ThinkAPI</strong> model gateway — shared account balance, group pricing, and transparent billing.
  </p>

  <p>
    <a href="https://thinkapi.ai/thinkspire"><img src="https://img.shields.io/badge/Launch-ThinkSpire-315cf5?style=for-the-badge" alt="Launch ThinkSpire" /></a>
    <a href="https://thinkapi.ai/thinkspire/studio"><img src="https://img.shields.io/badge/Open-Creative%20Studio-0ea5e9?style=for-the-badge" alt="Creative Studio" /></a>
    <a href="https://thinkapi.ai/thinkspire/recipes"><img src="https://img.shields.io/badge/Browse-Prompt%20Recipes-1e293b?style=for-the-badge" alt="Prompt Recipes" /></a>
    <a href="https://thinkapi.ai/en/learn/image-generation"><img src="https://img.shields.io/badge/Free%20Course-Image%20Generation-10b981?style=for-the-badge" alt="Free Image Generation Course" /></a>
  </p>

  <p>
    <a href="./README.md">简体中文</a> · <strong>English</strong> ·
    <a href="https://github.com/thinkapi-ai">ThinkAPI Profile</a> ·
    <a href="https://thinkapi.ai/en/solutions/image-api">Image API Solution</a> ·
    <a href="https://thinkapi.ai/en/pricing">Public Pricing</a> ·
    <a href="https://thinkapi.ai/en/status">24h Status</a> ·
    <a href="https://thinkapi.ai/llms.txt">llms.txt</a>
  </p>
</div>

---

## What is ThinkSpire?

**[ThinkSpire](https://thinkapi.ai/thinkspire)** is the **AI Creative Image Studio** integrated into **[ThinkAPI](https://thinkapi.ai/en)**. Prototype visuals interactively in the browser, iterate with mask editing and version comparison, and inspect the exact **API JSON payload** when you are ready to move into production code.

## Key Capabilities

- **Three Studio Modes (`/thinkspire/studio`)**: Text-to-Image, Multi-Reference Image-to-Image (JPG / PNG / WebP), and Image Edit with an HTML5 Mask Painter (automatically falling back to instruction-based local editing for models that do not use masks).
- **Iterative Flows & Visual Diffing**: Track versions (`V1`, `V2`, `V3`…) inside a flow, branch edits from any prior version, compare side-by-side or with an interactive before/after slider, star/finalize outputs, and inspect the exact gateway request JSON.
- **Prompt Assist & Style Chips**: AI Enhance, EN/ZH Translate, Reverse-Describe from uploaded references, built-in style chips (Linocut, Film, Ink, Pointillism, Studio), and dual-purpose key isolation between image generation and prompt assistance.
- **`[Variable]` Prompt Recipes (`/thinkspire/recipes`)**: Official and personal parameterized prompt templates with manual fill or 1-click AI fill, sending compiled prompts directly to the studio with recommended model & aspect ratio.
- **Gallery, Library & Private-by-Default Profiles**: Explore featured works with `⌘K` search, 1-click Remix or Reference attach, timeline history with 30-day trash recovery, and opt-in public creator profile links (`/thinkspire/creators/<handle>`).
- **Connected to ThinkAPI Learn**: Prompts and aspect ratios from the free [Image Generation Course](https://thinkapi.ai/en/learn/image-generation) open directly in ThinkSpire Studio.

## Programmatic Image Generation Examples

See [`./examples/`](./examples/) for runnable ThinkAPI gateway examples:
- [`examples/python-image-gen.py`](./examples/python-image-gen.py) — Zero-dependency Python script for OpenAI Images (`/v1/images/generations`) and Native Gemini (`/v1beta/models/{model}:generateContent`)
- [`examples/openai-image-generate.sh`](./examples/openai-image-generate.sh) & [`examples/openai-image-edit.sh`](./examples/openai-image-edit.sh) — `curl` generation & mask edit templates
- [`examples/gemini-image-generate.sh`](./examples/gemini-image-generate.sh) — Native Gemini image generation via `curl`
- [`examples/recipe-prompts.md`](./examples/recipe-prompts.md) — Starter `[variable]` prompt recipes for ThinkSpire

## Links & Ecosystem

- Image API & Pricing: [AI Image API Solution](https://thinkapi.ai/en/solutions/image-api) · [Public Models & Pricing](https://thinkapi.ai/en/pricing) · [Register](https://thinkapi.ai/auth/register) · [Partners](https://thinkapi.ai/en/partners) · [`llms.txt`](https://thinkapi.ai/llms.txt)
- Open-Source Repos: [`thinkapi-ai`](https://github.com/thinkapi-ai/thinkapi-ai) · [`thinkapi-cli`](https://github.com/thinkapi-ai/thinkapi-cli) · [`claude-code-codex-setup`](https://github.com/thinkapi-ai/claude-code-codex-setup) · [`ai-api-sdk-examples`](https://github.com/thinkapi-ai/ai-api-sdk-examples)
- Support: [support@thinkapi.ai](mailto:support@thinkapi.ai) · [Submit Ticket](https://thinkapi.ai/app/tickets?new=1)
