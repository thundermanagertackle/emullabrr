#!/usr/bin/env bash
set -euo pipefail

collect_client() {
  local state="$1" count="$2" result=0
  for ((i = 0; i < count; i++)); do
    result=$(((  result + state + i * 29 ) % 997))
  done
  echo "$result"
}

collect_client 29 29
