#!/usr/bin/env bash
# Hacker News Item API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./item.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/hackernews/item" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=1
