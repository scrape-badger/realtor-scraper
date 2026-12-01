#!/usr/bin/env bash
# Get property details with the ScrapeBadger Realtor.com Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/property.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/get-property

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/realtor/properties/8102930727" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'market=us'
