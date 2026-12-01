#!/usr/bin/env bash
# Search listings with the ScrapeBadger Realtor.com Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/realtor/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=Austin, TX' \
  --data-urlencode 'market=us' \
  --data-urlencode 'status=for_sale'
