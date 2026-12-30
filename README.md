<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=boursier-scraper"><img src="images/banner.png" alt="Boursier.com Scraper API by Piloterr – scrape Boursier.com data as JSON" width="100%"></a>
</p>

# Boursier.com Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=boursier-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Boursier.com Scraper API** lets you extract public data from Boursier.com as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Boursier.com Article API** — Returns a Boursier.com French financial news article from its URL: title, summary, image and text, for market monitoring.
- **Boursier.com Search API** — Lists Boursier.com French market headlines and links from the front page, a section URL or a title keyword, for news watch.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Boursier.com Article API](#boursiercom-article-api) | `/v2/boursier/article` | 100 | Returns a Boursier.com French financial news article from its URL |
| [Boursier.com Search API](#boursiercom-search-api) | `/v2/boursier/search` | 100 | Lists Boursier.com French market headlines and links from the front page, a section URL or a title keyword, for news watch. |

## Table of contents

- [How it works](#how-it-works)
- [Boursier.com Article API](#boursiercom-article-api)
- [Boursier.com Search API](#boursiercom-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=boursier-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Boursier.com Article API

Returns a Boursier.com French financial news article from its URL: title, summary, image and text, for market monitoring.

`GET | POST https://api.piloterr.com/v2/boursier/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of a Boursier.com article, or its path starting with a slash. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/boursier/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.boursier.com/actions/actualites/news/coinbase-piratee-pour-noel-1001076.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BoursierComArticle = {
  url?: string;
  title?: string;
  image_url?: string;
  paragraphs?: string[];
  description?: string;
};

const params = new URLSearchParams({
  "query": "https://www.boursier.com/actions/actualites/news/coinbase-piratee-pour-noel-1001076.html",
});

const response = await fetch(`https://api.piloterr.com/v2/boursier/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BoursierComArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/boursier/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.boursier.com/actions/actualites/news/coinbase-piratee-pour-noel-1001076.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.boursier.com/actions/actualites/news/coinbase-piratee-pour-noel-1001076.html",
  "title": "Coinbase piratée pour Noël",
  "image_url": "https://cdn-static.boursier.com/illustrations/photos/l_coinbase-2026.jpg",
  "paragraphs": [
    "Par La Rédaction Publié le 28/12/2026 à 14h04",
    "Des pirates informatiques auraient exploité une faille dans son système de traitement des dépôts pour dérober des fonds appartenant à l'e…"
  ],
  "description": "Conseils et cours de l'action COINBASE GLB RG-A - COIN - US19260Q1076. Retrouvez nos infos exclusives, l'historique de cotation."
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the article page that was read. |
| `title` | string | Article headline, in French. |
| `image_url` | string | URL of the main illustration. |
| `paragraphs` | string[] | Text lines of the page in order, including byline and promotional lines. |
| `description` | string | Page summary: the standfirst, or a stock presentation text on company news. |

## Boursier.com Search API

Lists Boursier.com French market headlines and links from the front page, a section URL or a title keyword, for news watch.

`GET | POST https://api.piloterr.com/v2/boursier/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Keyword filtering front-page headlines, a Boursier.com page URL, or empty for the front page. |
| `page` | number | — | Page number of 20 results, starting at 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/boursier/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.boursier.com/actualites/economie",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BoursierComSearch = {
  results?: {
    url?: string;
    title?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://www.boursier.com/actualites/economie",
});

const response = await fetch(`https://api.piloterr.com/v2/boursier/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BoursierComSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/boursier/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.boursier.com/actualites/economie"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.boursier.com/actualites/news/cryptomonnaies-le-bitcoin-vaut-il-toujours-le-coup-998790.html",
      "title": "Cryptomonnaies : le Bitcoin vaut-il toujours le coup ?"
    },
    {
      "url": "https://www.boursier.com/actualites/news/bitcoin-ethereum-stablecoins-dans-quelle-cryptomonnaie-investir-en-2026-2027-999708.html",
      "title": "Bitcoin, Ethereum, stablecoins... Dans quelle cryptomonnaie investir en 2026-2027 ?"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 2,
    "total_pages": 1,
    "total_results": 2
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Headlines of the page, each with title, url and, when shown, image_url. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `pagination` | object | page, per_page (number returned), total_results, total_pages and next, always null here. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Boursier.com plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=boursier-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Boursier.com?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/boursier/article` **100**, `/v2/boursier/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=boursier-scraper) for plans.

### What data does the Boursier.com API return?

Each endpoint returns structured JSON: **Boursier.com Article** — `url`, `title`, `image_url`, `paragraphs`, `description`; **Boursier.com Search** — `results[]`, `results[].url`, `results[].title`, `pagination`, `pagination.next`, `pagination.page`.

### How do I paginate Boursier.com results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=boursier-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=boursier-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=boursier-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=boursier-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Boursier.com is a trademark of its respective owner. This repository is not affiliated with or endorsed by Boursier.com. Examples are released under the MIT license.</sub>
