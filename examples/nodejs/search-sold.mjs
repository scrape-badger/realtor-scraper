// Search sold homes with the ScrapeBadger Realtor.com Scraper API.
//
// The same search endpoint with `status=sold`. Each result carries its last sold price
// and date.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-sold.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/search

const params = new URLSearchParams({
  location: 'Phoenix, AZ',
  market: 'us',
  status: 'sold',
});

const response = await fetch(`https://scrapebadger.com/v1/realtor/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
