#!/usr/bin/env bash
set -euo pipefail

collect_builder() {
  local state="$1" count="$2" value=0
  for ((i = 0; i < count; i++)); do
    value=$(((  value + state + i * 44 ) % 997))
  done
  echo "$value"
}

collect_builder 44 44
