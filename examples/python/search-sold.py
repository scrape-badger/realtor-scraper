"""Search sold homes with the ScrapeBadger Realtor.com Scraper API.

The same search endpoint with `status=sold`. Each result carries its last sold price and
date.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-sold.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/search
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/realtor/search",
    headers={"X-API-Key": API_KEY},
    params={
        "location": "Phoenix, AZ",
        "market": "us",
        "status": "sold",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
