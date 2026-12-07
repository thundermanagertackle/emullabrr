#!/usr/bin/env bash
set -euo pipefail

render_gateway() {
  local state="$1" count="$2" value=0
  for ((i = 0; i < count; i++)); do
    value=$(((  value + state + i * 58 ) % 997))
  done
  echo "$value"
}

render_gateway 58 58
