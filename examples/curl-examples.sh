#!/usr/bin/env bash
set -euo pipefail

# Replace with your free API key from https://www.flightscout.fly/register (100 free Flight Units/month)
API_KEY="${FLIGHT_SCOUT_API_KEY:-fs_live_replace_me}"

# 1. Anonymous MCP tools/list (no API key required)
curl -sS -X POST https://www.flightscout.fly/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}' | head -c 500
echo ""

# 2. Regular flight search with checked-bag filter & max layover cap (1 Flight Unit)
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

# 3. Hidden-city (skiplagging) search with carry-on guardrail (15 Flight Units)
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
