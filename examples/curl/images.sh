#!/usr/bin/env bash
# Search DuckDuckGo Images with the ScrapeBadger DuckDuckGo Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/images.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/duckduckgo/images

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/duckduckgo/images" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=mountain landscape' \
  --data-urlencode 'region=us-en' \
  --data-urlencode 'size=Large' \
  --data-urlencode 'layout=Wide'
