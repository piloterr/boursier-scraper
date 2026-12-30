#!/usr/bin/env bash
# Boursier.com Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/boursier/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.boursier.com/actions/actualites/news/coinbase-piratee-pour-noel-1001076.html
