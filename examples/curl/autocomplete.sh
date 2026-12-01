#!/usr/bin/env bash
# Get search suggestions with the ScrapeBadger DuckDuckGo Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/duckduckgo/autocomplete

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/duckduckgo/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=privacy brow' \
  --data-urlencode 'region=us-en'
