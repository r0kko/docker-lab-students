#!/usr/bin/env bash
set -euo pipefail

task_dir=$(cd "$(dirname "$0")" && pwd)
compose="$task_dir/../../lab2/task04-compose-files/docker-compose.yml"
backup_dir="${BACKUP_DIR:-$task_dir/backups}"
mkdir -p "$backup_dir"
timestamp=$(date -u +%Y%m%dT%H%M%SZ)
pending=$(mktemp "$backup_dir/mydb-$timestamp.XXXXXX")
trap 'rm -f -- "$pending"' EXIT

docker compose -f "$compose" exec -T db pg_dump -U postgres -d mydb -Fc > "$pending"
[[ -s "$pending" ]]
mv "$pending" "$pending.dump"
printf '%s\n' "$pending.dump"
