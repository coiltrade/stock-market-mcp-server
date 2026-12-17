# Coil: stock market MCP server

**Gives your AI judgment about the US stock market, not just prices: when to trade, when to wait, when to sit in cash.**

[![Coil MCP connector](https://glama.ai/mcp/connectors/trade.coil/stock-market-scanner/badges/score.svg)](https://glama.ai/mcp/connectors/trade.coil/stock-market-scanner)

Coil is a remote MCP server. You add one address to your AI app and nothing is installed:

```
https://mcp.coil.trade/mcp
```

It reads the market top-down, the way a trading desk does:

1. **The gate.** Is the US stock market worth trading today? Trade, be selective or stand down, per book.
2. **Rotation.** Where is money moving across about 50 sector ETFs and macro instruments?
3. **Leaders and entries.** Which names lead, and what is each name's entry window: READY, SETUP, WAIT, BASING, CHASE or FALLING?
4. **What you hold.** Is the trend behind a position you own still intact?

It covers the S&P 500, the Nasdaq-100 and a macro book of bonds, income, gold and commodities, plus a BTC/ETH trend read.
Coil publishes its live record at [coil.trade/results](https://coil.trade/results), win or lose, and each day's scores
are sha256-committed before outcomes are known ([commitment log](https://coil.trade/api/board/proof)).

Read-only. Coil never places orders for you and never touches your accounts. If your agent trades, it does so at
your own broker.

This repository holds the connection docs and small examples. The server itself is hosted; there is no server code here.

## Connect

The free tools need no key, no account and no card.

### Claude (Desktop and claude.ai)

Fastest: open [Coil in Claude's connector directory](https://claude.ai/directory/connectors/coil) and press Connect.

Or set it up by hand: open **Customize**, then **Connectors**. Choose **Add**, then **Add custom connector**. Name it
`Coil` and paste `https://mcp.coil.trade/mcp`. If the menu names have moved, follow Anthropic's custom connector guide.

### Claude Code

```bash
claude mcp add --transport http coil https://mcp.coil.trade/mcp
```

Keep the `--transport http` flag: without it Claude Code registers a local command instead of a remote server.
Run `claude mcp list` to check that Coil loaded.

### Cursor

One click: [Add to Cursor](cursor://anysphere.cursor-deeplink/mcp/install?name=coil&config=eyJ1cmwiOiJodHRwczovL21jcC5jb2lsLnRyYWRlL21jcCJ9)

Or paste this into Cursor's MCP settings (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "coil": { "url": "https://mcp.coil.trade/mcp" }
  }
}
```

### VS Code

One click: [Add to VS Code](https://vscode.dev/redirect/mcp/install?name=coil&config=%7B%22name%22%3A%22coil%22%2C%22url%22%3A%22https%3A%2F%2Fmcp.coil.trade%2Fmcp%22%2C%22type%22%3A%22http%22%7D)

Or put this in `.vscode/mcp.json`:

```json
{
  "servers": {
    "coil": { "type": "http", "url": "https://mcp.coil.trade/mcp" }
  }
}
```

### ChatGPT

Install [Coil from ChatGPT's plugin directory](https://chatgpt.com/plugins/plugin_asdk_app_6ae23aaf58248191bc25858dedce26c9),
listed as "Coil Live" by Coil Technologies LLC. It installs the same free tools.

Or connect it yourself: open ChatGPT **Plugins**, press **+**, then **Add custom MCP server**. Name it `Coil` and paste
`https://mcp.coil.trade/mcp` as the server URL. Leave authentication off, because the free tools need no key. Custom
MCP servers depend on your ChatGPT plan and workspace settings.

### Codex

```bash
codex mcp add coil --url https://mcp.coil.trade/mcp
```

### Any other MCP app

Add a remote (HTTP) server with the address `https://mcp.coil.trade/mcp`. Most clients take:

```json
{ "mcpServers": { "coil": { "url": "https://mcp.coil.trade/mcp" } } }
```

## Try it

Ask in plain words. Your app picks the tool.

- "What is the stock market doing, and is it worth trading?"
- "Which stocks are at an entry?"
- "Is NVDA a buy, a hold or a wait on Coil's board?"

## Tools

All tools are read-only except the storefront cart tools, which change only this session's cart. The live list is
always at [tools.json](https://coil.trade/.well-known/mcp/tools.json).

### Free, no key

These serve a sample of the board's morning read: the session's first publish, fixed for the day, with the three
highest-scored names per book.

| Tool | What it answers |
|---|---|
| `get_market_regime` | Is the market risk-on or risk-off? Whether the US stock market is worth trading today. |
| `get_rotation` | Which sectors are leading? Where the money is moving. |
| `get_sector_read` | How is a sector doing, and which stocks lead it? |
| `get_market_leaders` | Which stocks are leading the market, and does the gate let them be bought? |
| `get_buy_list` | What US stocks are at an entry? Each candidate with its entry window. |
| `get_stock_read` | Is NVDA a buy? Buy, wait or chase, its band, entry window, hold label and leader flag. |
| `get_stock_summary` | Is NVDA a buy, and what does Coil say about it, in a single read? |
| `why_not` | Why isn't Coil buying NVDA? The plain reason a name is not a buy today. |
| `get_technical_rating` | Which way is NVDA pointing on each timeframe, and do the timeframes agree? |
| `check_my_trade` | Is my trade sound? Your trade held against the desk's principles before it is placed. |
| `get_hold_state` | Is the trend behind a position I own still intact? |
| `get_morning_brief` | What should I know before the open? Gate, rotation, set-ups and leaders in one read. |
| `get_day_board` | Which tickers were moving in the last day-trade session? |
| `get_board_changes` | What changed on the board since a stored state hash? |
| `get_crypto_trend` | Are Bitcoin and Ethereum in an uptrend, or in cash? |
| `get_crypto_day` | Which crypto coins are in an uptrend right now? |
| `get_crypto_night` | Which crypto coin has the strongest overnight momentum? |
| `get_crypto_setups` | Which crypto coins show a set-up shape right now? |
| `score_record` | How has Coil's score done in its public record, wins and misses alike? |
| `list_research` | What has Coil published in its research studies, including the ones that failed? |
| `get_live_setup` | How an agent connects to Coil Live and starts in dry-run. |

### Coil Live

Each free read above has a `_live` twin (for example `get_market_regime_live`) that returns the live board. These are
live only:

| Tool | What it returns |
|---|---|
| `get_full_board` | The complete live board in one payload: every scored name, sector lanes, both buy-list lanes, regime and crypto books. |
| `get_engine_feed` | Each name's structural stop and target, risk-reward, conviction and entry lane. |
| `get_live_rules` | The versioned rulebook: exits first, how a stop is placed, sizing on the stop, fail-closed rules. |
| `get_board_asof` | The scores Coil published on a past date, sha256-committed before outcomes were known. |

In a Claude app, sign in with your Coil Live key when a live tool asks. In other apps, send it as an
`X-License-Key` header. Then call `get_live_setup`.

### Storefront

`search_products`, `get_product_details`, `get_cart`, `add_to_cart`, `update_cart_item`, `remove_from_cart`,
`checkout_handoff`, `search_policies`, `get_fulfillment_options`, `save_memory`, `recall_memories`. They build a cart
for this session and hand a person a checkout link. They move no money.

## Free versus paid

| | Free | Coil Live |
|---|---|---|
| Price | $0, no key, no card | $49/mo or $419/yr, 7-day free trial |
| Data | A sample of the morning read: the session's first publish, fixed for the day | The live board, re-scored about every 5 minutes in US market hours and through the evening and overnight session |
| Lists | The three highest-scored names per book, headline fields | Full lists, exact scores, each name's stop, target and conviction, and the rulebook |

Plans and terms: [coil.trade/pricing](https://coil.trade/pricing).

## HTTP API

The same reads are plain JSON over HTTPS. See [coil.trade/developers](https://coil.trade/developers) and the
[OpenAPI file](https://coil.trade/openapi.json).

- **No key:** 9 endpoints, among them today's board sample (`/api/board/free`), the change hash (`/api/board/state`),
  the public record and the study index.
- **Free key:** 25 calls a day across 7 priced reads, from an email address, no card.
- **Pay per call with x402:** from $0.001 a read in USDC, no account and no key.
- **Coil Live licence:** opens every per-call read without a per-call charge, plus the engine feed and rulebook.

Runnable examples against the free endpoints are in [`examples/`](examples/).

## On Glama

Coil's listing on [Glama](https://glama.ai/mcp/connectors/trade.coil/stock-market-scanner) shows every tool with its
quality score and the server's uptime, so you can look before you connect.

## Links

[Website](https://coil.trade) · [Connect](https://coil.trade/connect) · [Developers](https://coil.trade/developers) ·
[Live record](https://coil.trade/results) · [Server card](https://coil.trade/.well-known/mcp/server-card.json) ·
[llms.txt](https://coil.trade/llms.txt) · [Disclosures](https://coil.trade/disclosures) · support@coil.trade

Official MCP Registry name: `trade.coil/stock-market-scanner`.

## Disclaimer

Coil is software and an impersonal research publication, the same for every reader. It is not investment advice or a
recommendation to buy or sell. It never places orders for you and never touches your
accounts. Markets can lose money, and past results do not predict future ones.

The documentation and examples in this repository are MIT licensed. The Coil service, its data and its name are not
covered by that licence; use of the service is governed by the [terms](https://coil.trade/terms).
