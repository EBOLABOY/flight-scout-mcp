# Flight Scout MCP & AI Agent Skill

[![Official MCP Registry](https://img.shields.io/badge/MCP%20Registry-fly.flightscout%2Fflight--scout-0d7a5f)](https://registry.modelcontextprotocol.io/v0.1/servers/fly.flightscout%2Fflight-scout/versions/latest)
[![Glama MCP](https://img.shields.io/badge/Glama-Verified%20Connector-0d7a5f)](https://glama.ai/mcp/connectors/de.izlx/flight-scout)
[![mcptry Score](https://img.shields.io/badge/mcptry-100%2F100%20Security%20A-0d7a5f)](https://mcptry.com/servers/de.izlx/flight-scout)
[![Serverdex](https://img.shields.io/badge/Serverdex-Top%2020%20Travel-0d7a5f)](https://serverdex.io/server/de-izlx-flight-scout)
[![LobeHub MCP](https://img.shields.io/badge/LobeHub-Grade%20A%2084%2F100-0d7a5f)](https://lobehub.com/mcp/ebolaboy-flight-scout-mcp)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Official MCP Registry ID: `fly.flightscout/flight-scout` (legacy `de.izlx/flight-scout` remains active; both point to `https://www.flightscout.fly/mcp`).

**Live flight search, destination explore, lowest-fare calendars, and hidden-city (skiplagging) deals for Claude, Cursor, Windsurf, OpenClaw, and custom AI agents — across 10 global currencies with zero login wall on web and a keyless MCP trial (up to 20 uncached calls / 60 Flight Units per IP/day).**

- **Live Web App (No Login Required):** [https://www.flightscout.fly](https://www.flightscout.fly)
- **Daily Verified Deals Board:** [https://www.flightscout.fly/deals](https://www.flightscout.fly/deals)
- **Flight Scout vs. Skiplagged:** [https://www.flightscout.fly/alternatives/skiplagged](https://www.flightscout.fly/alternatives/skiplagged)
- **Hosted Streamable HTTP MCP Endpoint:** `https://www.flightscout.fly/mcp`
- **OpenAPI 3.1 Spec:** [https://www.flightscout.fly/openapi.json](https://www.flightscout.fly/openapi.json)

---

## Why Flight Scout?

1. **Real-Time Nonstop vs. Hidden-City Savings** — Scans up to 10–40 beyond-hub destinations in parallel to compare nonstop baseline fares against hidden-city itineraries (Dec 19, 2026 snapshot for Jan 18, 2027: `IAD → FRA` direct baseline `$1,233.50` vs. `IAD → FRA → BLQ` on Lufthansa `LH419` at `$519.40`, 0 extra stops before FRA; historical snapshot, baseline airline/fare class not guaranteed matched).
2. **Built-In LLM Safety Guardrails (v1.0.2+)** — Prevents AI agents from recommending a skiplagging trap to travelers with checked luggage (`carry_on_only` fail-fast at `0` quota cost) and scopes `max_layover_minutes` strictly to *pre-exit* segments.
3. **10 Global Markets & Currencies** — Live local pricing in `USD`, `GBP`, `EUR`, `CNY`, `HKD`, `JPY`, `SGD`, `AUD`, `CAD`, and `KRW`.
4. **Direct Airline & OTA Booking Links** — Returns live multi-platform booking options alongside fare rules (carry-on & checked baggage allowances).

---

## Quickstart: Connect via MCP (10 Seconds)

Point any Streamable HTTP MCP client at `https://www.flightscout.fly/mcp` — works **keyless out of the box** (up to 20 uncached calls / 60 Flight Units per IP/day, 60 calls/hour, cached hits cost `0` units). Add `X-API-Key` for higher limits (100 free Flight Units/month at https://www.flightscout.fly/register).

### Claude Desktop / Cursor / Windsurf

Keyless (zero setup):

```json
{
  "mcpServers": {
    "flight-scout": {
      "type": "streamable-http",
      "url": "https://www.flightscout.fly/mcp"
    }
  }
}
```

With an optional free API key (100 Flight Units/month):

```json
{
  "mcpServers": {
    "flight-scout": {
      "type": "streamable-http",
      "url": "https://www.flightscout.fly/mcp",
      "headers": {
        "X-API-Key": "YOUR_FLIGHT_SCOUT_API_KEY"
      }
    }
  }
}
```

### Cline: direct remote HTTP

In Cline, open **MCP Servers → Configure** and add this entry to the `mcpServers` object. Cline's documented transport value is **`streamableHttp`**:

```json
{
  "mcpServers": {
    "flight-scout": {
      "type": "streamableHttp",
      "url": "https://www.flightscout.fly/mcp",
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

Leave `autoApprove` empty to review tool calls in the client. `X-API-Key` is optional: keyless clients can call all 5 tools within the per-IP anonymous trial (up to 20 uncached calls / 60 Flight Units per IP/day; cached hits cost 0 units). Add `headers.X-API-Key` for 100 free Flight Units/month.

### Clients with local stdio only: mcp-remote

Install Node.js 18 or later, then use the upstream [`mcp-remote`](https://github.com/geelen/mcp-remote) bridge in a client that supports local `command` / `args` MCP configuration:

```json
{
  "mcpServers": {
    "flight-scout": {
      "command": "npx",
      "args": [
        "-y",
        "mcp-remote",
        "https://www.flightscout.fly/mcp",
        "--transport",
        "http-only"
      ]
    }
  }
}
```

Use a current `mcp-remote` release. `http-only` selects the hosted Streamable HTTP transport.

### Claude Code CLI

```bash
# Keyless trial (no API key required)
claude mcp add --transport http flight-scout https://www.flightscout.fly/mcp

# Optional: pass a free API key for 100 Flight Units/month
claude mcp add --transport http flight-scout https://www.flightscout.fly/mcp \
  --header "X-API-Key: YOUR_FLIGHT_SCOUT_API_KEY"
```

> **Free Tier (MCP v1.1.0):** Works **keyless out of the box** — up to **20 uncached calls / 60 Flight Units per IP/day** (60 calls/hour, cached hits cost `0` units) across all 5 tools including `explore_destinations`. Sign up free at [https://www.flightscout.fly/register](https://www.flightscout.fly/register) for **100 free Flight Units/month** (no credit card required). Supports MCP session lifecycle (`Mcp-Session-Id`, `DELETE /mcp`), protocol versions `2025-06-18` and `2025-03-26`, and browser CORS.

[Register for free](https://www.flightscout.fly/register) for 100 Flight Units/month. For account usage, add `"X-API-Key": "YOUR_FLIGHT_SCOUT_API_KEY"` to your HTTP client's headers using your real key. Omit the header entirely for the trial. Never commit a real key.

On 2026-12-20 we verified keyless `initialize`, `tools/list`, `search_hidden_city_flights` advisory, session lifecycle, and revocation against the hosted endpoint, not individual GUI clients. See [Cline documentation](https://docs.cline.bot/mcp/mcp-overview) and the [mcp-remote README](https://github.com/geelen/mcp-remote).

---

## Available MCP Tools

| Tool | Cost | Key Parameters | What It Does |
|---|---:|---|---|
| `search_airports` | `0` units (no key) | `query`, `locale` | Resolve city names or partial codes to 3-letter IATA airport codes |
| `explore_destinations` | `1` unit | `origin`, `date`, `return_date`, `theme`, `scope`, `max_price`, `currency`, `limit` | Discover the cheapest destinations reachable from an origin city/airport on a date or date range (inspiration / anywhere search) |
| `search_flights` | `1` unit | `origin`, `destination`, `date`, `currency`, `baggage_filter`, `max_layover_minutes`, `with_booking_summary` | Search regular one-way or round-trip flights with baggage/layover filters and booking links |
| `search_fare_calendar` | `3` units | `origin`, `destination`, `date_start`, `date_end`, `currency` | Find the cheapest departure dates across a flexible window |
| `search_hidden_city_flights` | `15` units (trial: up to 5 cities; free API key: up to 10 cities) | `origin`, `destination`, `date`, `max_destinations`, `carry_on_only`, `max_layover_minutes`, `with_booking_summary` | Compare nonstop baseline vs. hidden-city (skiplagging) itineraries with carry-on & pre-exit layover guardrails |

---

## Runnable AI Travel Agent Example (Zero Dependencies)

Python 3.10+. The first two commands need no keys. The last uses `OPENAI_API_KEY` and may incur model charges.

```sh
python3 examples/travel_agent_mcp.py --check
python3 examples/travel_agent_mcp.py --airports London
python3 examples/travel_agent_mcp.py --ask "Which airports serve London?"
```

See the [example guide](examples/README.md) for fare searches, quotas and privacy notes.

## CLI Agent Skill (OpenClaw / Terminal Agents)

Install the managed CLI skill in one command:

```bash
curl -fsSL https://www.flightscout.fly/skill/install.sh | bash
```

Or use the included [skills/flight-scout/scripts/call_api.py](skills/flight-scout/scripts/call_api.py) directly:

```bash
cp skills/flight-scout/.env.example skills/flight-scout/.env
# Add your FLIGHT_SCOUT_API_KEY in .env

# Regular search (includes direct booking links by default)
python3 skills/flight-scout/scripts/call_api.py search \
  --from ORD --to LHR --date 2027-01-12 --market US --currency USD \
  --baggage-filter checked_included --max-layover-minutes 240

# Cheapest destinations ("anywhere" / inspiration search)
python3 skills/flight-scout/scripts/call_api.py explore \
  --from JFK --date 2027-01-15 --currency USD --limit 15

# Hidden-city search (carry-on guardrail + booking links enabled by default)
python3 skills/flight-scout/scripts/call_api.py hidden-city-sync \
  --from DFW --to LHR --date 2027-01-12 --market US --currency USD
```

See [skills/flight-scout/SKILL.md](skills/flight-scout/SKILL.md) and [examples/curl-examples.sh](examples/curl-examples.sh) for more examples.

---

## Mandatory Hidden-City (Skiplagging) Rules

Before booking any hidden-city itinerary, always follow these rules:
1. **Carry-on bag only** — checked luggage is routed to the ticketed final airport, not your layover exit.
2. **One-way tickets only** — skipping a segment on a round-trip automatically cancels all remaining legs.
3. **Passport & visa eligibility** — check-in agents verify entry rules for the ticketed final destination.
4. **Skip frequent-flyer numbers** — avoid attaching loyalty accounts or repeating the same airline frequently.

---

## Pricing & Links

- **Web Search & Daily Deals:** Free, no account needed ([flightscout.fly](https://www.flightscout.fly) / [flightscout.fly/deals](https://www.flightscout.fly/deals))
- **API / MCP Free Tier:** Keyless MCP trial up to 20 uncached calls / 60 Flight Units per IP/day (60 calls/hour, cached hits 0 units) + 100 Flight Units / month with a free API key
- **Plus (\$15/mo):** 1,500 Flight Units / month, 20-city deep scan
- **Pro (\$49/mo):** 6,000 Flight Units / month + \$0.012/unit metered overage, 40-city scan
- **Support:** `hello@flightscout.fly`

---

## Repository Scope & License

This repository contains the **MIT-licensed** public MCP configuration manifests, CLI agent skill, documentation, and API examples for the hosted Flight Scout service (`https://www.flightscout.fly`).
