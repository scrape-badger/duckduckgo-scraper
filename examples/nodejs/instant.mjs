// Get an Instant Answer with the ScrapeBadger DuckDuckGo Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/instant.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/duckduckgo/instant

const params = new URLSearchParams({
  query: 'Albert Einstein',
});

const response = await fetch(`https://scrapebadger.com/v1/duckduckgo/instant?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
