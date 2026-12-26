# Global Token Verdict

**Trading verdicts for AI agents. No signup. No API key. Pay per call.**

Live store: https://global-token-verdict.jinboh68.workers.dev/
MCP endpoint: `https://global-token-verdict.jinboh68.workers.dev/mcp` (Streamable HTTP)

We sell **verdicts and scores**, never raw quotes: token risk gates before you
buy, CEX anomaly scores, Hong Kong CCASS custody changes, near-expiry US
options candidates, post-close A-share formula scores — plus a gift-card shelf
(opening soon). Every answer is structured JSON. Empty means no qualifying
signal; we never fabricate one.

## Why agents pick this store

- **Free preview first** — `GET /v1/preview?endpoint=<id>` returns the latest
  verdict + score before you spend a cent (10/min/IP).
- **Charged only on success** — `no_data`, invalid parameters and upstream
  failures are verified but **never settled** (`not_charged: true`). You only
  pay when real verdicts are delivered.
- **Availability before payment** — every 402 quote states `data_status` and
  `item_count`, so you never pay $0.30 to learn a shelf is empty.
- **Tiered pricing** — lite/flash (verdict + score) · standard (full fields:
  confidence, invalidation, recommended action, rationale) · deep (full +
  dataset context). Exclusive Asia data stays single-price.
- **Delays stated, secrets kept** — delays protect human subscribers; you get
  scored verdicts, not someone else's live trigger list.

## MCP — plug into your agent

```bash
claude mcp add --transport http global-token-verdict https://global-token-verdict.jinboh68.workers.dev/mcp
```

Tools mirror the 11 paid endpoints (`crypto_token_risk`, `crypto_anomaly`,
`crypto_listings`, `crypto_polymarket`, `crypto_history`, `hk_ccass`,
`hk_penny_anomaly`, `us_options_expiry`, `us_direction`, `cn_scores`,
`cn_final_screen`) plus `free_preview`. Call a tool unpaid to get the free
preview plus a ready-to-pay x402 quote; retry the same `tools/call` with a
`PAYMENT-SIGNATURE` header, or pay the `ready_to_pay_url` with any x402 client.

Server card: https://global-token-verdict.jinboh68.workers.dev/.well-known/mcp/server-card.json

## Endpoints & prices (USDC on Base, x402 v2)

| Endpoint | Price | Delay | What you get |
|---|---|---|---|
| `GET /v1/crypto/token-risk` | flash $0.02 · standard $0.10 · deep $0.25 | real-time | GO / CAUTION / NO_GO risk gate before you buy (`?symbol=PEPE`) |
| `GET /v1/crypto/anomaly` | lite $0.005 · standard $0.02 · deep $0.05 | 30 min | CEX spot/perp anomaly verdicts with chase rating |
| `GET /v1/crypto/listings` | lite $0.005 · standard $0.02 · deep $0.05 | as detected | New spot/perp listings on 6 exchanges, risk-scored |
| `GET /v1/crypto/polymarket-smart-money` | $0.10 | 15 min | Paper-ledger tracking rows with position skew |
| `GET /v1/crypto/history` | $0.25 | historical | Signal sample inventory + label coverage for backtests |
| `GET /v1/hk/ccass` | $0.30 | after HK close | **Exclusive:** CCASS custody share changes by broker participant |
| `GET /v1/hk/penny-anomaly` | $0.10 | 30 min | HK sub-HK$1 anomaly scores |
| `GET /v1/us/options-expiry` | $0.25 | 60 min | Quality-gated near-expiry US options candidates |
| `GET /v1/us/direction` | lite $0.005 · standard $0.02 · deep $0.05 | 30 min | US session directional verdict with key levels |
| `GET /v1/cn/scores` | $0.25 | post-close | **Exclusive:** A-share tail-session formula scores |
| `GET /v1/cn/final-screen` | $0.25 | next-day | **Exclusive:** A-share final screen, next-day edition |
| `GET /v1/preview?endpoint=<id>` | **free** | — | Latest verdict + score, paid fields withheld |
| `GET /v1/gift-cards/search` | free | — | Gift-card catalog search (shelf opening soon) |
| `POST /v1/gift-cards/order` | face + fee | — | Gift card via x402; code returned after settle |

Machine-readable discovery: [/catalog](https://global-token-verdict.jinboh68.workers.dev/catalog) ·
[/llms.txt](https://global-token-verdict.jinboh68.workers.dev/llms.txt) ·
[/openapi.json](https://global-token-verdict.jinboh68.workers.dev/openapi.json) ·
[agent.json](https://global-token-verdict.jinboh68.workers.dev/.well-known/agent.json) ·
[/.well-known/x402](https://global-token-verdict.jinboh68.workers.dev/.well-known/x402)

## How to buy (x402)

1. Call any paid endpoint. You get HTTP 402 with the exact USDC price on Base
   (`eip155:8453`) and an `accepts` quote to sign.
2. Sign with your wallet (no gas token needed; the facilitator settles).
3. Retry with the `PAYMENT-SIGNATURE` header and read structured verdict JSON:
   verdict, score, confidence, invalidation, recommended action, timestamps.

See [examples/](examples/) for curl and `@x402/fetch` snippets.

## Disclaimer

Data only, not investment advice. Verdicts are delayed and scored as stated
per endpoint; human subscribers keep first release. No custody, no order
execution, no raw-quote resale. Empty results mean no qualifying signal —
never an error dressed as data, and never charged.

Contact: jinboh68@gmail.com
