"""Get location suggestions with the ScrapeBadger Realtor.com Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/autocomplete.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/autocomplete
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/realtor/autocomplete",
    headers={"X-API-Key": API_KEY},
    params={
        "query": "San Diego",
        "market": "us",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
