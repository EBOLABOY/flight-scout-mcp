---
name: flight-scout
description: Search real-time regular flights, lowest fare calendars, destination exploration, and hidden-city (skiplagging) deals across 10 global currencies via the Flight Scout API, returning verified savings, safety guardrails, and direct booking links.
homepage: https://www.flightscout.fly/skill
metadata:
  openclaw:
    homepage: https://www.flightscout.fly/skill
    primaryEnv: FLIGHT_SCOUT_API_KEY
    requires:
      bins:
        - python3
      env:
        - FLIGHT_SCOUT_API_BASE_URL
        - FLIGHT_SCOUT_API_KEY
---

# Flight Scout Skill

Live flight, destination explore, and hidden-city (skiplagging) search skill powered by the Flight Scout REST API (`https://www.flightscout.fly`). Also available as a Streamable HTTP MCP server at `https://www.flightscout.fly/mcp` (`fly.flightscout/flight-scout`, MCP v1.1.0) with 5 tools (`explore_destinations` added) and a keyless trial (up to 20 uncached calls / 60 Flight Units per IP/day; cached hits cost 0 units) plus `Mcp-Session-Id` / `DELETE /mcp` session lifecycle.

## Setup & Environment

`scripts/call_api.py` automatically loads `.env` from the skill root directory (explicit shell environment variables take precedence):

- `FLIGHT_SCOUT_API_BASE_URL` (defaults to `https://www.flightscout.fly` when unset)
- `FLIGHT_SCOUT_API_KEY` (free tier includes 100 Flight Units/month)
- `FLIGHT_SCOUT_API_TIMEOUT_SECONDS` (default `45`)

Keep real keys only in local `.env` (never commit `.env`).

## Confirm Before Calling

1. Origin IATA airport code (use `airport-search` if the user gives a city name)
2. Destination IATA airport code
3. Travel date (`YYYY-MM-DD`)
4. Cabin class (`economy` default, or `business` / `first`), passengers (`1` default), and whether the user needs checked luggage or a max layover cap

## Commands

Use [scripts/call_api.py](scripts/call_api.py):

```bash
# Regular flight search (booking links included by default)
python3 {baseDir}/scripts/call_api.py search --from ORD --to LHR --date 2027-01-12 --market US --currency USD --baggage-filter checked_included --max-layover-minutes 240

# Hidden-city (skiplagging) search (carry-on only, booking links included by default)
python3 {baseDir}/scripts/call_api.py hidden-city-sync --from DFW --to LHR --date 2027-01-12 --market US --currency USD --max-layover-minutes 180

# Lowest fare calendar across a date range
python3 {baseDir}/scripts/call_api.py calendar --from JFK --to LHR --date-start 2027-01-10 --date-end 2027-01-25 --market US --currency USD

# Cheapest destinations ("anywhere" / inspiration search)
python3 {baseDir}/scripts/call_api.py explore --from JFK --date 2027-01-15 --currency USD --limit 15

# Airport lookup & quota check
python3 {baseDir}/scripts/call_api.py airport-search --query London
python3 {baseDir}/scripts/call_api.py usage --period month
```

## Routing Rules

- Regular fares: `search` (`--baggage-filter any|checked_included|carry_on_only`, `--max-layover-minutes N`)
- Airport autocomplete: `airport-search`
- Flexible-date lowest fares: `calendar`
- Destination inspiration ("anywhere" / cheapest destinations): `explore` (`--theme`, `--scope all|intl|domestic`, `--max-price`, `--limit`)
- Hidden-city fares:
  - Immediate response: `hidden-city-sync` (uses `--carry-on-only` by default; pass `--checked-bag` if the user insists on checking bags so the 0-unit safety check fires instead of recommending an invalid ticket; `--max-layover-minutes` filters pre-exit layovers only)
  - Deep async scan: `hidden-city-job-create` + `job-status --job-id <id>`
- Quota & billing cycle: `usage`

## Presenting Results to the User (Important)

- Lead with a concise summary in the user's language (English or Chinese) instead of dumping raw JSON unless JSON is explicitly requested.
- **Always surface clickable booking links** returned in `booking_summary.options[].url` (the `https://www.flightscout.fly/go/...` links) alongside `provider_name` and live price — and include `booking.trip_com` as fallback when present.
- For regular flights: report price, currency, stops, duration, carrier/flight numbers, baggage rules (`fare_rules.cabin_baggage` / `checked_baggage`), and the direct booking link.
- For hidden-city deals: clearly show the nonstop baseline vs. hidden-city price, dollar & percentage savings, the ticketed final airport vs. exit airport, the booking link, and the 3 mandatory rules:
  1. Carry-on bag only (checked bags go to the ticketed final destination).
  2. One-way tickets only (skipping a segment cancels remaining legs).
  3. Valid passport/visa for the ticketed final destination; skip frequent-flyer numbers.
- On API errors, preserve `request_id`, `error.code`, and `error.message`; on `quota_exceeded`, also show `meta.remaining_units` and `meta.cycle_ends_at`.

Full contract: [references/api-contract.md](references/api-contract.md)
