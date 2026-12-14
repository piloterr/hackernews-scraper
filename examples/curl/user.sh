#!/usr/bin/env bash
# Hacker News User API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./user.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/hackernews/user" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=pg
