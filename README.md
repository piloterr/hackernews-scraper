<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Hacker News Scraper API by Piloterr – scrape Hacker News data as JSON" width="100%"></a>
</p>

# Hacker News Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Hacker News Scraper API** lets you extract public data from Hacker News as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Hacker News Item API** — Fetch one Hacker News story or comment by numeric id or item URL.
- **Hacker News Search API** — Search Hacker News stories by keyword, or read the front page at news.ycombinator.com.
- **Hacker News User API** — Fetch one Hacker News profile by username or profile URL.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Hacker News Item API](#hacker-news-item-api) | `/v2/hackernews/item` | 100 | Fetch one Hacker News story or comment by numeric id or item URL. |
| [Hacker News Search API](#hacker-news-search-api) | `/v2/hackernews/search` | 100 | Search Hacker News stories by keyword, or read the front page at news.ycombinator.com. |
| [Hacker News User API](#hacker-news-user-api) | `/v2/hackernews/user` | 100 | Fetch one Hacker News profile by username or profile URL. |

## Table of contents

- [How it works](#how-it-works)
- [Hacker News Item API](#hacker-news-item-api)
- [Hacker News Search API](#hacker-news-search-api)
- [Hacker News User API](#hacker-news-user-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Hacker News Item API

Fetch one Hacker News story or comment by numeric id or item URL.

`GET | POST https://api.piloterr.com/v2/hackernews/item` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. A numeric item id, or a news.ycombinator.com item URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/hackernews/item",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "1",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type HackerNewsItem = {
  id?: number;
  url?: string;
  text?: unknown;
  time?: number;
  type?: string;
  score?: number;
  title?: string;
  author?: string;
  item_url?: string;
  parent_id?: unknown;
  comment_ids?: number[];
  comments_count?: number;
};

const params = new URLSearchParams({
  "query": "1",
});

const response = await fetch(`https://api.piloterr.com/v2/hackernews/item?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as HackerNewsItem;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/hackernews/item
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "1"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": 1,
  "url": "http://ycombinator.com",
  "text": null,
  "time": 1160418111,
  "type": "story",
  "score": 57,
  "title": "Y Combinator",
  "author": "example",
  "item_url": "https://news.ycombinator.com/item?id=1",
  "parent_id": null,
  "comment_ids": [
    15,
    487171
  ],
  "comments_count": 3
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | integer |  |
| `url` | string |  |
| `text` | null |  |
| `time` | integer |  |
| `type` | string |  |
| `score` | integer |  |
| `title` | string |  |
| `author` | string |  |
| `item_url` | string |  |
| `parent_id` | null |  |
| `comment_ids` | integer[] |  |
| `comments_count` | integer |  |

## Hacker News Search API

Search Hacker News stories by keyword, or read the front page at news.ycombinator.com.

`GET | POST https://api.piloterr.com/v2/hackernews/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. A keyword, the Hacker News front page, or an hn.algolia.com search URL. |
| `page` | number | — | Optional. Page number starting at 1. Defaults to 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/hackernews/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "python",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type HackerNewsSearch = {
  results?: {
    id?: number;
    url?: string;
    text?: unknown;
    score?: number;
    title?: string;
    author?: string;
    item_url?: string;
    created_at?: string;
    comments_count?: number;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "python",
});

const response = await fetch(`https://api.piloterr.com/v2/hackernews/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as HackerNewsSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/hackernews/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "python"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": 45751400,
      "url": "https://emily.space/posts/251023-uv",
      "text": null,
      "score": 2214,
      "title": "Uv is the best thing to happen to the Python ecosystem in a decade",
      "author": "example",
      "item_url": "https://news.ycombinator.com/item?id=45751400",
      "created_at": "2025-10-29T18:57:29Z",
      "comments_count": 1324
    }
  ],
  "pagination": {
    "next": "https://hn.algolia.com/?query=python&page=1",
    "page": 1,
    "per_page": 20,
    "total_pages": 50,
    "total_results": 550681
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | integer |  |
| `results[].url` | string |  |
| `results[].text` | null |  |
| `results[].score` | integer |  |
| `results[].title` | string |  |
| `results[].author` | string |  |
| `results[].item_url` | string |  |
| `results[].created_at` | string |  |
| `results[].comments_count` | integer |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Hacker News User API

Fetch one Hacker News profile by username or profile URL.

`GET | POST https://api.piloterr.com/v2/hackernews/user` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. A username, or a news.ycombinator.com user URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/hackernews/user",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "pg",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type HackerNewsUser = {
  id?: string;
  about?: string;
  karma?: number;
  created?: number;
  username?: string;
  profile_url?: string;
  submitted_ids?: number[];
  submitted_count?: number;
};

const params = new URLSearchParams({
  "query": "pg",
});

const response = await fetch(`https://api.piloterr.com/v2/hackernews/user?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as HackerNewsUser;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/hackernews/user
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "pg"}
```
</details>

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "id": "example",
  "about": "example",
  "karma": 0,
  "created": 0,
  "username": "example",
  "profile_url": "example",
  "submitted_ids": [
    0
  ],
  "submitted_count": 0
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `about` | string |  |
| `karma` | integer |  |
| `created` | integer |  |
| `username` | string |  |
| `profile_url` | string |  |
| `submitted_ids` | integer[] |  |
| `submitted_count` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Item | Search | User |
|---|---|---|---|
| cURL (Bash) | [`item`](examples/curl/item.sh) | [`search`](examples/curl/search.sh) | [`user`](examples/curl/user.sh) |
| PHP | [`item`](examples/php/item.php) | [`search`](examples/php/search.php) | [`user`](examples/php/user.php) |
| C# | [`item`](examples/csharp/Item.cs) | [`search`](examples/csharp/Search.cs) | [`user`](examples/csharp/User.cs) |
| Go | [`item`](examples/go/item.go) | [`search`](examples/go/search.go) | [`user`](examples/go/user.go) |
| Java | [`item`](examples/java/ItemExample.java) | [`search`](examples/java/SearchExample.java) | [`user`](examples/java/UserExample.java) |
| Ruby | [`item`](examples/ruby/item.rb) | [`search`](examples/ruby/search.rb) | [`user`](examples/ruby/user.rb) |
| Node.js | [`item`](examples/nodejs/item.mjs) | [`search`](examples/nodejs/search.mjs) | [`user`](examples/nodejs/user.mjs) |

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
- **One API key, hundreds of sources** — Hacker News plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Hacker News?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/hackernews/item` **100**, `/v2/hackernews/search` **100**, `/v2/hackernews/user` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Hacker News API return?

Each endpoint returns structured JSON: **Hacker News Item** — `id`, `url`, `text`, `time`, `type`, `score`; **Hacker News Search** — `results[]`, `results[].id`, `results[].url`, `results[].text`, `results[].score`, `results[].title`; **Hacker News User** — `id`, `about`, `karma`, `created`, `username`, `profile_url`.

### How do I paginate Hacker News results?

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Hacker News is a trademark of its respective owner. This repository is not affiliated with or endorsed by Hacker News. Examples are released under the MIT license.</sub>
