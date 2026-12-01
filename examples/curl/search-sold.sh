#!/usr/bin/env bash
# Search sold homes with the ScrapeBadger Realtor.com Scraper API.
# The same search endpoint with `status=sold`. Each result carries its last sold price
# and date.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-sold.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/realtor/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=Phoenix, AZ' \
  --data-urlencode 'market=us' \
  --data-urlencode 'status=sold'
