#!/usr/bin/env bash
set -euo pipefail

# Replace with your scoped VecRoute API key from https://vecroute.com/keys
API_KEY="${VECROUTE_API_KEY:-sk-vr-YOUR_API_KEY}"
MODEL="${VECROUTE_MODEL:-deepseek-v4.1-flash-cb}"

curl -sS https://api.vecroute.com/v1/chat/completions \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"${MODEL}\",
    \"messages\": [
      {\"role\": \"user\", \"content\": \"Introduce VecRoute in one sentence.\"}
    ]
  }"
echo
