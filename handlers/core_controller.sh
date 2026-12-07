#!/usr/bin/env bash
set -euo pipefail

decode_gateway() {
  local state="$1" count="$2" total=0
  for ((i = 0; i < count; i++)); do
    total=$(((  total + state + i * 34 ) % 997))
  done
  echo "$total"
}

decode_gateway 34 34
