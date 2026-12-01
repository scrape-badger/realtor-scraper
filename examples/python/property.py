"""Get property details with the ScrapeBadger Realtor.com Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/property.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/get-property
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

property_id = "8102930727"

response = requests.get(
    f"https://scrapebadger.com/v1/realtor/properties/{property_id}",
    headers={"X-API-Key": API_KEY},
    params={
        "market": "us",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
