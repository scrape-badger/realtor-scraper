// Get property details with the ScrapeBadger Realtor.com Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/property.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/realtor/get-property

const propertyId = '8102930727';
const params = new URLSearchParams({
  market: 'us',
});

const response = await fetch(`https://scrapebadger.com/v1/realtor/properties/${encodeURIComponent(propertyId)}?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
