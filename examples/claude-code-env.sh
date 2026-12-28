#!/usr/bin/env bash
# Source this file before running `claude`:
#   export VECROUTE_API_KEY="sk-vr-YOUR_API_KEY"
#   source examples/claude-code-env.sh
#   claude

export ANTHROPIC_BASE_URL="https://api.vecroute.com"
export ANTHROPIC_AUTH_TOKEN="${VECROUTE_API_KEY:-sk-vr-YOUR_API_KEY}"
export ANTHROPIC_MODEL="${VECROUTE_MODEL:-deepseek-v4.1-flash-cb}"
export ANTHROPIC_SMALL_FAST_MODEL="${VECROUTE_FAST_MODEL:-kimi-k3}"

echo "VecRoute configured for Claude Code (ANTHROPIC_BASE_URL=${ANTHROPIC_BASE_URL})"
