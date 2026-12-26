#!/usr/bin/env bash
# Global Token Verdict — free calls you can run right now (no wallet needed).
BASE=https://global-token-verdict.jinboh68.workers.dev

# 1) Catalog: every endpoint, price, tier, delay, data status
curl -s "$BASE/catalog"

# 2) Free preview: latest verdict + score before you pay
curl -s "$BASE/v1/preview?endpoint=crypto-token-risk"

# 3) Unpaid paid-endpoint call -> HTTP 402 with the exact x402 quote
#    (accepts[0]: scheme exact, USDC on Base eip155:8453, amount, payTo)
curl -si "$BASE/v1/crypto/token-risk?tier=flash" | head -20

# 4) MCP: list tools / free preview tool (Streamable HTTP, JSON-RPC 2.0)
curl -s -X POST "$BASE/mcp" -H 'content-type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
curl -s -X POST "$BASE/mcp" -H 'content-type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"free_preview","arguments":{"endpoint":"crypto-anomaly"}}}'

# 5) MCP unpaid tool call -> preview + ready_to_pay_url + quote to sign.
#    Sign accepts[0], then retry with -H "PAYMENT-SIGNATURE: <base64 payload>"
#    (or pay ready_to_pay_url with any x402 client). Charged only on success.
curl -s -X POST "$BASE/mcp" -H 'content-type: application/json' \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"crypto_anomaly","arguments":{"tier":"lite"}}}'
