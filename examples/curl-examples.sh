#!/usr/bin/env bash
set -euo pipefail

# Optional free API key from https://www.flightscout.fly/register (100 free Flight Units/month).
# Keyless MCP trial works without a key (up to 20 uncached calls / 60 Flight Units per IP/day).
API_KEY="${FLIGHT_SCOUT_API_KEY:-fs_live_replace_me}"

# 1. MCP session lifecycle: initialize (negotiates protocol + returns Mcp-Session-Id)
INIT_HEADERS=$(mktemp)
curl -sS -D "$INIT_HEADERS" -o /dev/null -X POST https://www.flightscout.fly/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"curl-demo","version":"1.0"}}}'
SESSION_ID=$(awk 'BEGIN{IGNORECASE=1} /^mcp-session-id:/ {gsub("\r","",$2); print $2}' "$INIT_HEADERS")
rm -f "$INIT_HEADERS"
echo "Mcp-Session-Id: ${SESSION_ID}"

# 2. List all 5 MCP tools (keyless)
curl -sS -X POST https://www.flightscout.fly/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -H "Mcp-Session-Id: ${SESSION_ID}" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}' | head -c 500
echo ""

# 3. End the MCP session
curl -sS -o /dev/null -w "DELETE /mcp -> %{http_code}\n" -X DELETE https://www.flightscout.fly/mcp \
  -H "Mcp-Session-Id: ${SESSION_ID}"

# 4. Regular flight search with checked-bag filter & max layover cap (1 Flight Unit)
curl -sS -X POST https://www.flightscout.fly/v1/flights/search \
  -H "Content-Type: application/json" \
  -H "X-API-Key: ${API_KEY}" \
  -d '{
    "origin": "ORD",
    "destination": "LHR",
    "date": "2027-01-12",
    "cabin_class": "economy",
    "locale": "en-US",
    "market": "US",
    "currency": "USD",
    "baggage_filter": "checked_included",
    "max_layover_minutes": 240,
    "with_booking_summary": true,
    "booking_summary_limit": 1
  }' | head -c 500
echo ""

# 5. Explore cheapest destinations from an origin (1 Flight Unit)
curl -sS -X POST https://www.flightscout.fly/v1/flights/explore \
  -H "Content-Type: application/json" \
  -H "X-API-Key: ${API_KEY}" \
  -d '{
    "origin": "JFK",
    "date": "2027-01-12",
    "currency": "USD",
    "scope": "all",
    "limit": 15
  }' | head -c 500
echo ""

# 6. Hidden-city (skiplagging) search with carry-on guardrail (15 Flight Units)
curl -sS -X POST https://www.flightscout.fly/v1/flights/hidden-city/search \
  -H "Content-Type: application/json" \
  -H "X-API-Key: ${API_KEY}" \
  -d '{
    "origin": "DFW",
    "destination": "LHR",
    "date": "2027-01-12",
    "cabin_class": "economy",
    "locale": "en-US",
    "market": "US",
    "currency": "USD",
    "max_destinations": 10,
    "carry_on_only": true,
    "max_layover_minutes": 180,
    "with_booking_summary": true,
    "booking_summary_limit": 1
  }' | head -c 500
echo ""
