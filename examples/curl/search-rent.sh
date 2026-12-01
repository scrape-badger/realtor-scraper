#!/usr/bin/env bash
# Search rentals with the ScrapeBadger Realtor.com Scraper API.
# Rentals carry a monthly rent range in `list_price_min` and `list_price_max`.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-rent.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/realtor/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=Chicago, IL' \
  --data-urlencode 'market=us' \
  --data-urlencode 'status=for_rent'
