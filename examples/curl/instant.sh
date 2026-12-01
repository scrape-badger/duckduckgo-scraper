#!/usr/bin/env bash
# Get an Instant Answer with the ScrapeBadger DuckDuckGo Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/instant.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/duckduckgo/instant

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/duckduckgo/instant" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=Albert Einstein'
