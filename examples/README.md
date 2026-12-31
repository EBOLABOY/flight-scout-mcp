# Flight Scout travel agent

Use Python 3.10+ from the repository root. No pip packages, account or model needed for these free checks:

```sh
python3 examples/travel_agent_mcp.py --check
python3 examples/travel_agent_mcp.py --airports London
```

## Direct searches

Replace the date with a future date. These commands run immediately and consume units.

```sh
python3 examples/travel_agent_mcp.py --search LHR JFK 2027-06-15 --currency USD
python3 examples/travel_agent_mcp.py --search LHR JFK 2027-06-15 --hidden-city --carry-on-only
```

Regular searches and destination explore cost 1 unit, calendars 3, and hidden-city searches 15 (up to 5 cities on keyless trial, 10 with a free API key); airport lookups cost 0 units. The keyless trial allows up to 20 uncached calls and 60 Flight Units per IP per UTC day (60 calls/hour; cached hits cost 0 units), subject to shared capacity. Trial balances print to stderr. If set, `FLIGHT_SCOUT_API_KEY` automatically uses account billing instead. [Register](https://www.flightscout.fly/register) for 100 free monthly units.

Hidden-city tickets may violate airline terms. Never assume checked bags can be retrieved at a connection. Skipping a flight can cancel later legs; check visa and entry rules for the ticketed destination. Compare with a normal ticket and confirm current prices before booking.

## Optional AI mode

Set `OPENAI_API_KEY` securely in the environment. Never commit credentials. `OPENAI_MODEL` defaults to `gpt-4o-mini`; only override `OPENAI_BASE_URL` (default `https://api.openai.com/v1`) with a trusted HTTPS Chat Completions provider. It receives the model key, prompt and tool outputs and may bill you. Do not include personal documents or secrets.

```sh
python3 examples/travel_agent_mcp.py --ask "Which London airport codes can I use?"
```

The example maps live MCP schemas to functions, allows up to five calls and asks before spending flight units. Hidden-city tools are excluded unless both flags above are passed. Large results are truncated for the model; use direct search for full output. No bookings are made.

[Flight Scout](https://www.flightscout.fly) | [MCP setup](https://www.flightscout.fly/skill) | [Deals](https://www.flightscout.fly/deals)
