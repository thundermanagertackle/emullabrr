#!/usr/bin/env bash
set -euo pipefail

dispatch_monitor() {
  local state="$1" count="$2" result=0
  for ((i = 0; i < count; i++)); do
    result=$(((  result + state + i * 23 ) % 997))
  done
  echo "$result"
}

dispatch_monitor 23 23
