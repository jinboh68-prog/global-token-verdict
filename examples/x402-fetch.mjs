// Pay-per-call verdict with @x402/fetch — the client handles the 402
// quote, signing and retry for you. Charged only on successful delivery:
// a no_data answer is verified but never settled.
//
//   npm install @x402/fetch viem
//   PRIVATE_KEY=0x... node x402-fetch.mjs
//
// Use a dedicated agent wallet holding a little USDC on Base.
// Never commit a real key; read it from your environment/secret store.
import { wrapFetchWithPayment } from "@x402/fetch";
import { privateKeyToAccount } from "viem/accounts";

const account = privateKeyToAccount(process.env.PRIVATE_KEY);
const fetchWithPay = wrapFetchWithPayment(fetch, account);

const BASE = "https://global-token-verdict.jinboh68.workers.dev";

// Cheapest scan in the store: top-5 CEX anomalies, verdict + score, $0.005.
const res = await fetchWithPay(`${BASE}/v1/crypto/anomaly?tier=lite`);
const verdicts = await res.json();
console.log(verdicts.status, verdicts.charged, verdicts.items);

// Risk gate before buying a token — standard tier, full fields, $0.10.
// const res2 = await fetchWithPay(`${BASE}/v1/crypto/token-risk?symbol=PEPE`);
// console.log(await res2.json());
