# Flight Scout MCP & AI Agent Skill

[![Official MCP Registry](https://img.shields.io/badge/MCP%20Registry-de.izlx%2Fflight--scout-0d7a5f)](https://registry.modelcontextprotocol.io/v0.1/servers?search=de.izlx%2Fflight-scout)
[![Glama MCP](https://img.shields.io/badge/Glama-Verified%20Connector-0d7a5f)](https://glama.ai/mcp/connectors/de.izlx/flight-scout)
[![mcptry Score](https://img.shields.io/badge/mcptry-99%2F100%20Security%20A-0d7a5f)](https://mcptry.com/servers/de.izlx/flight-scout)
[![Serverdex](https://img.shields.io/badge/Serverdex-Top%2020%20Travel-0d7a5f)](https://serverdex.io/server/de-izlx-flight-scout)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

**Live flight search, lowest-fare calendars, and hidden-city (skiplagging) deals for Claude, Cursor, Windsurf, OpenClaw, and custom AI agents — across 10 global currencies with zero login wall on web.**

- **Live Web App (No Login Required):** [https://www.flightscout.fly](https://www.flightscout.fly)
- **Daily Verified Deals Board:** [https://www.flightscout.fly/deals](https://www.flightscout.fly/deals)
- **Flight Scout vs. Skiplagged:** [https://www.flightscout.fly/alternatives/skiplagged](https://www.flightscout.fly/alternatives/skiplagged)
- **Hosted Streamable HTTP MCP Endpoint:** `https://www.flightscout.fly/mcp`
- **OpenAPI 3.1 Spec:** [https://www.flightscout.fly/openapi.json](https://www.flightscout.fly/openapi.json)

---

## Why Flight Scout?

1. **Real-Time Nonstop vs. Hidden-City Savings** — Scans up to 10–40 beyond-hub destinations in parallel to uncover 20%–65% fare gaps on the exact same aircraft (e.g., `DFW → LHR` nonstop at `$1,412` vs. `DFW → LHR → MAD` on British Airways `BA192` at `$532`).
2. **Built-In LLM Safety Guardrails (v1.0.2+)** — Prevents AI agents from recommending a skiplagging trap to travelers with checked luggage (`carry_on_only` fail-fast at `0` quota cost) and scopes `max_layover_minutes` strictly to *pre-exit* segments.
3. **10 Global Markets & Currencies** — Live local pricing in `USD`, `GBP`, `EUR`, `CNY`, `HKD`, `JPY`, `SGD`, `AUD`, `CAD`, and `KRW`.
4. **Direct Airline & OTA Booking Links** — Returns live multi-platform booking options alongside fare rules (carry-on & checked baggage allowances).

---

## Quickstart: Connect via MCP (10 Seconds)

Point any Streamable HTTP MCP client at `https://www.flightscout.fly/mcp`:

### Claude Desktop / Cursor / Windsurf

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
      "headers": {
        "X-API-Key": "YOUR_FLIGHT_SCOUT_API_KEY"
      },
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

Leave `autoApprove` empty to review tool calls in the client. API keys are required for flight-search tools; the anonymous discovery and airport tool do not require a key.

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
        "http-only",
        "--header",
        "X-API-Key:${FLIGHT_SCOUT_API_KEY}"
      ],
      "env": {
        "FLIGHT_SCOUT_API_KEY": "YOUR_FLIGHT_SCOUT_API_KEY"
      }
    }
  }
}
```

The bridge substitutes the environment variable. The header argument intentionally contains no space around `:` to follow the upstream Windows compatibility guidance. Keep the real key in your local client configuration or secret store. Use a current `mcp-remote` release; `http-only` selects the hosted Streamable HTTP transport.

These two configuration examples were checked against [Cline's official MCP documentation](https://docs.cline.bot/mcp/mcp-overview) and the [upstream mcp-remote README](https://github.com/geelen/mcp-remote) on **2026-12-11**. We verified the hosted endpoint's anonymous `initialize` and `tools/list` responses, but did not perform a GUI-client test or execute a paid flight search for this documentation update.

### Claude Code CLI

```bash
claude mcp add --transport http flight-scout https://www.flightscout.fly/mcp \
  --header "X-API-Key: YOUR_FLIGHT_SCOUT_API_KEY"
```

> **Free Tier:** `initialize`, `tools/list`, and `search_airports` work **anonymously with no API key**. Sign up free at [https://www.flightscout.fly/register](https://www.flightscout.fly/register) for **100 free Flight Units/month** (no credit card required).

---

## Available MCP Tools

| Tool | Cost | Key Parameters | What It Does |
|---|---:|---|---|
| `search_airports` | `0` units (no key) | `query`, `locale` | Resolve city names or partial codes to 3-letter IATA airport codes |
| `search_flights` | `1` unit | `origin`, `destination`, `date`, `currency`, `baggage_filter`, `max_layover_minutes`, `with_booking_summary` | Search regular one-way or round-trip flights with baggage/layover filters and booking links |
| `search_fare_calendar` | `3` units | `origin`, `destination`, `date_start`, `date_end`, `currency` | Find the cheapest departure dates across a flexible window |
| `search_hidden_city_flights` | `15` units | `origin`, `destination`, `date`, `max_destinations`, `carry_on_only`, `max_layover_minutes`, `with_booking_summary` | Compare nonstop baseline vs. hidden-city (skiplagging) itineraries with carry-on & pre-exit layover guardrails |

---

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
- **API / MCP Free Tier:** 100 Flight Units / month
- **Plus (\$15/mo):** 1,500 Flight Units / month, 20-city deep scan
- **Pro (\$49/mo):** 6,000 Flight Units / month + \$0.012/unit metered overage, 40-city scan
- **Support:** `hello@flightscout.fly`

---

## Repository Scope & License

This repository contains the **MIT-licensed** public MCP configuration manifests, CLI agent skill, documentation, and API examples for the hosted Flight Scout service (`https://www.flightscout.fly`).
