#!/usr/bin/env bash
set -euo pipefail

task_dir=$(cd "$(dirname "$0")" && pwd)
compose="$task_dir/../../lab2/task04-compose-files/docker-compose.yml"
file="${1:?Использование: ./restore.sh <файл.dump>}"

docker compose -f "$compose" exec -T db \
  pg_restore -U postgres -d mydb --clean --if-exists --single-transaction --no-owner < "$file"
printf 'База mydb восстановлена.\n'
