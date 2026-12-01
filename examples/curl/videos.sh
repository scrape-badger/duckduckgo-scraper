#!/usr/bin/env bash
# Search DuckDuckGo Videos with the ScrapeBadger DuckDuckGo Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/videos.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/duckduckgo/videos

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/duckduckgo/videos" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=how to make sourdough bread' \
  --data-urlencode 'region=us-en'
