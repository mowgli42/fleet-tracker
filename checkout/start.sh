#!/usr/bin/env bash
# Start SvelteKit dev server on the assigned checkout port.
set -euo pipefail
: "${CHECKOUT_ARTIFACTS:?}"
: "${PORT:?}"
: "${LOOP_ROOT:?}"

# shellcheck source=/dev/null
source "${LOOP_ROOT}/scripts/checkout/_lib.sh"

cd "$(dirname "$0")/.."

if [[ ! -d node_modules ]]; then
  npm ci
fi

: >"${CHECKOUT_ARTIFACTS}/pids.txt"

setsid npm run dev -- --host 127.0.0.1 --port "${PORT}" --strictPort \
  >>"${CHECKOUT_ARTIFACTS}/dev.log" 2>&1 &
echo $! >>"${CHECKOUT_ARTIFACTS}/pids.txt"

wait_for_port "${PORT}" 60