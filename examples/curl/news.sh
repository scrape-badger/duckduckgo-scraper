#!/usr/bin/env bash
# Search DuckDuckGo News with the ScrapeBadger DuckDuckGo Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/news.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/duckduckgo/news

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/duckduckgo/news" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=climate change' \
  --data-urlencode 'region=us-en' \
  --data-urlencode 'timelimit=week'
