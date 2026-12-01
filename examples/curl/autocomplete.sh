#!/usr/bin/env bash
# Get location suggestions with the ScrapeBadger Realtor.com Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/autocomplete

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/realtor/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=San Diego' \
  --data-urlencode 'market=us'
