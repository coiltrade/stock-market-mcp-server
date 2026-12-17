#!/usr/bin/env bash
# Coil free reads with curl. No key, no account, no payment.
# Docs: https://coil.trade/developers
set -euo pipefail

BASE="https://coil.trade"

# 1. Today's board sample: per book (spx, qqq, macro, crypto) the regime and the three highest-scored names.
curl -s "$BASE/api/board/free"

# 2. The change hash. Free and unlimited: poll it, and read again only when a book's hash moves.
curl -s "$BASE/api/board/state"

# 3. The engine's live record next to SPY and QQQ, published win or lose.
curl -s "$BASE/api/perf"

# 4. The index of published research studies, failed ones included.
curl -s "$BASE/api/research"

# 5. The same free read over MCP: call one tool on the remote server with a single JSON-RPC request.
curl -s "https://mcp.coil.trade/mcp" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"get_market_regime","arguments":{}}}'

# With a free key (25 calls a day, no card; get one at https://coil.trade/key), the market regime over HTTP:
#   curl -s "$BASE/api/board/regime" -H "X-Coil-Key: YOUR_FREE_KEY"
# Without a key that route answers HTTP 402 with its x402 price.
