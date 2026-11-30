# litellm-proxy

LiteLLM Proxy on Coolify, with per-key dollar budgets, fronting the Meta Llama API.

## Models

- `llama-4-maverick` — meta_llama/Llama-4-Maverick-17B-128E-Instruct-FP8
- `llama-4-scout` — meta_llama/Llama-4-Scout-17B-16E-Instruct-FP8
- `llama-3.3-70b` — meta_llama/Llama-3.3-70B-Instruct
- `llama-3.3-8b` — meta_llama/Llama-3.3-8B-Instruct

## Env vars (set in Coolify, never committed here)

- `LLAMA_API_KEY` — Meta Llama API key (the $150 dev credit)
- `LITELLM_MASTER_KEY` — proxy admin key, must start with `sk-`
- `LITELLM_SALT_KEY` — encrypts provider keys stored in the DB
- `DATABASE_URL` — Postgres connection string for budgets + spend tracking

## Use

Apps call the proxy's OpenAI-compatible endpoint with a virtual key:

```bash
curl http://<proxy-url>/v1/chat/completions \
  -H "Authorization: Bearer <virtual-key>" \
  -H "Content-Type: application/json" \
  -d '{"model": "llama-3.3-70b", "messages": [{"role": "user", "content": "hi"}]}'
```

Mint a capped virtual key with the master key:

```bash
curl http://<proxy-url>/key/generate \
  -H "Authorization: Bearer <master-key>" \
  -H "Content-Type: application/json" \
  -d '{"max_budget": 10, "budget_duration": "30d"}'
```
