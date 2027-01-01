#!/usr/bin/env bash
set -euo pipefail
: "${PORT:?}"

BASE="http://127.0.0.1:${PORT}"

check_page() {
  local path="$1" needle="$2"
  local body
  body="$(curl -fsS "${BASE}${path}")"
  grep -qF "$needle" <<<"$body" || {
    echo "smoke: ${path} missing expected text: ${needle}" >&2
    exit 1
  }
}

check_page "/" "Dashboard"
check_page "/" "Fleet overview"
check_page "/fleet" "Fleet"
check_page "/maintenance" "Maintenance"
check_page "/parts" "Parts on order"

npm test