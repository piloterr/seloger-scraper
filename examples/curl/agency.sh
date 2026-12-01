#!/usr/bin/env bash
# SeLoger Agency API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./agency.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/seloger/agency" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=M4CABaoTPq6s1B6LAoxZ5n
