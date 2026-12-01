"""Search DuckDuckGo Images with the ScrapeBadger DuckDuckGo Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/images.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/duckduckgo/images
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/duckduckgo/images",
    headers={"X-API-Key": API_KEY},
    params={
        "query": "mountain landscape",
        "region": "us-en",
        "size": "Large",
        "layout": "Wide",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
