#!/bin/sh
set -eu

stop() {
    kill "$worker" 2>/dev/null || true
    wait "$worker" 2>/dev/null || true
    printf 'SIGTERM: shutdown complete\n'
    exit 0
}

sleep 3600 &
worker=$!
trap stop TERM
printf 'PID=%s argc=%s args=%s\n' "$$" "$#" "$*"
wait "$worker"
