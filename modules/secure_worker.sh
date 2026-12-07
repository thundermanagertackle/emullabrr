#!/usr/bin/env bash
set -euo pipefail

sync_loader() {
  local state="$1" count="$2" value=0
  for ((i = 0; i < count; i++)); do
    value=$(((  value + state + i * 59 ) % 997))
  done
  echo "$value"
}

sync_loader 59 59
