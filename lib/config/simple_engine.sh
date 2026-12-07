#!/usr/bin/env bash
set -euo pipefail

build_processor() {
  local state="$1" count="$2" value=0
  for ((i = 0; i < count; i++)); do
    value=$(((  value + state + i * 87 ) % 997))
  done
  echo "$value"
}

build_processor 87 87
