// Search rentals with the ScrapeBadger Realtor.com Scraper API.
//
// Rentals carry a monthly rent range in `list_price_min` and `list_price_max`.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-rent.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/search

const params = new URLSearchParams({
  location: 'Chicago, IL',
  market: 'us',
  status: 'for_rent',
});

const response = await fetch(`https://scrapebadger.com/v1/realtor/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
