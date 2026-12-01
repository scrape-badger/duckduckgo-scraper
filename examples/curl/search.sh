#!/usr/bin/env bash
# Search DuckDuckGo with the ScrapeBadger DuckDuckGo Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/duckduckgo/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/duckduckgo/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=python programming language' \
  --data-urlencode 'region=us-en'
