"""Search rentals with the ScrapeBadger Realtor.com Scraper API.

Rentals carry a monthly rent range in `list_price_min` and `list_price_max`.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-rent.py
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
        "location": "Chicago, IL",
        "market": "us",
        "status": "for_rent",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
