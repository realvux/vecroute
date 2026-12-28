# VecRoute — Unified OpenAI, Anthropic & Gemini AI API Gateway

Fast, pay-as-you-go LLM API gateway for **Claude Code**, **Claude Cowork / Desktop**, **Cursor**, **Cline**, **Codex CLI**, **Hermes Agent**, **OpenCode**, **n8n**, and **Dify** — prepaid credits from **$1 USD** (or **50,000 VND via automated 24/7 VietQR**), zero monthly subscriptions.

- **Website (EN):** https://vecroute.com/
- **Website (VI):** https://vecroute.com/vi
- **Live Model Catalog & Pricing:** https://vecroute.com/models · https://vecroute.com/pricing
- **1-Click Setup Hub:** https://vecroute.com/setup
- **Integration Guides:**
  - [Claude Code CLI](https://vecroute.com/docs/claude-code)
  - [Claude Cowork / Desktop](https://vecroute.com/docs/claude-cowork)
  - [Hermes Agent](https://vecroute.com/docs/hermes)
  - [Cursor IDE](https://vecroute.com/docs/cursor)
  - [Cline (VS Code)](https://vecroute.com/docs/cline)
  - [All Docs](https://vecroute.com/docs)

---

## API Endpoints

| Protocol / Tool | Base URL | Note |
| --- | --- | --- |
| **OpenAI-Compatible** (Cursor, Cline, Codex CLI, OpenCode, Hermes, n8n, Dify) | `https://api.vecroute.com/v1` | **Include `/v1`** |
| **Anthropic Messages** (Claude Code, Claude Cowork / Desktop, Anthropic SDK) | `https://api.vecroute.com` | **Do NOT include `/v1`** |
| **Google Gemini** (`v1beta/models/{model}:generateContent`) | `https://api.vecroute.com/v1beta` | Bearer auth header |

## Example Live Models

Check real-time availability and exact token / per-call pricing anytime at [vecroute.com/models](https://vecroute.com/models):

- `deepseek-v4.1-flash-cb` — Fast coding & agent workflows (per-token)
- `kimi-k3` — Ultra-low-cost long-context model (per-token)
- `glm-5.3-flash` — Low flat per-request billing (per-request)
- `gpt-6.2-astra` — High-reasoning flagship model (per-token)

---

## Quickstart

### 1. cURL (OpenAI-Compatible)

```bash
curl https://api.vecroute.com/v1/chat/completions \
  -H "Authorization: Bearer sk-vr-YOUR_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "deepseek-v4.1-flash-cb",
    "messages": [{"role": "user", "content": "Hello VecRoute!"}]
  }'
```

See [examples/curl-chat.sh](./examples/curl-chat.sh).

### 2. OpenAI TypeScript / Python SDK

```ts
import OpenAI from "openai";

const client = new OpenAI({
  baseURL: "https://api.vecroute.com/v1",
  apiKey: process.env.VECROUTE_API_KEY,
});

const res = await client.chat.completions.create({
  model: "deepseek-v4.1-flash-cb",
  messages: [{ role: "user", content: "Write a clean TS email validator." }],
});

console.log(res.choices[0]?.message?.content);
```

```python
from openai import OpenAI

client = OpenAI(
    base_url="https://api.vecroute.com/v1",
    api_key="sk-vr-YOUR_API_KEY",
)

res = client.chat.completions.create(
    model="deepseek-v4.1-flash-cb",
    messages=[{"role": "user", "content": "Hello VecRoute!"}],
)
print(res.choices[0].message.content)
```

See [examples/openai-sdk.ts](./examples/openai-sdk.ts).

### 3. Claude Code CLI

```bash
export ANTHROPIC_BASE_URL="https://api.vecroute.com"
export ANTHROPIC_AUTH_TOKEN="sk-vr-YOUR_API_KEY"
claude
```

See [examples/claude-code-env.sh](./examples/claude-code-env.sh) and the [Claude Code guide](https://vecroute.com/docs/claude-code).

### 4. Claude Cowork / Desktop

1. Open **Settings → Account / Advanced** and enable **Developer Mode**, then restart.
2. Open **Settings → Developer → Third-Party Inference Gateway**.
3. Set Base URL to `https://api.vecroute.com` (**without `/v1`**) and paste your `sk-vr-...` key.
4. Click **Apply locally** and choose **Continue with Gateway**.

Full guide: https://vecroute.com/docs/claude-cowork

### 5. Hermes Agent

```bash
curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash
hermes model
```

Pick **Custom OpenAI-compatible endpoint**, set Base URL to `https://api.vecroute.com/v1` (**with `/v1`**), enter your `sk-vr-...` key and a live model ID (e.g. `deepseek-v4.1-flash-cb`), then run `hermes`.

Full guide: https://vecroute.com/docs/hermes

### 6. Cursor, Cline, Roo Code, n8n & Dify

- **Provider:** OpenAI Compatible
- **Base URL:** `https://api.vecroute.com/v1`
- **API Key:** `sk-vr-YOUR_API_KEY`
- **Model ID:** Pick any live ID from [vecroute.com/models](https://vecroute.com/models)

---

## Hướng dẫn nhanh bằng tiếng Việt

**VecRoute** ([vecroute.com/vi](https://vecroute.com/vi)) là cổng API AI thống nhất tương thích **OpenAI, Anthropic và Gemini** dành cho lập trình viên Việt Nam:

- **Không cần thẻ Visa / không phí thuê bao tháng:** Nạp trả trước tự động **24/7 qua VietQR từ 50.000₫** (hoặc thẻ quốc tế từ $1).
- **Chính xác từng micro-dollar:** Chỉ trừ tiền khi request thành công, hỗ trợ giới hạn ngân sách cứng theo từng API key.
- **Đổi đúng 2 dòng code:**
  - OpenAI SDK / Cursor / Cline / Roo Code / n8n / Dify: `https://api.vecroute.com/v1` (**có `/v1`**)
  - Anthropic SDK / Claude Code / Claude Cowork: `https://api.vecroute.com` (**không `/v1`**)
- Xem bảng giá trực tiếp tại [vecroute.com/vi/pricing](https://vecroute.com/vi/pricing) và hướng dẫn cài đặt 1 chạm tại [vecroute.com/docs](https://vecroute.com/vi/docs).

---

## License

[MIT](./LICENSE) © 2026 [VecRoute](https://vecroute.com/)
