#!/usr/bin/env bash
# いま動いている dsh のログイン URL（トークンつき）を1行で出す。
# トークンは起動のたびに変わり、コンテナのログにだけ出る。外の名前（既定 dsh.no32.tk）に付け替えて出す。
# 使い方: ./login-url.sh [外の名前]   （例: ./login-url.sh dsh.example.com）
set -Eeuo pipefail
cd "$(dirname "$0")"
host=${1:-${DSH_PUBLIC_HOST:-dsh.no32.tk}}
container=dsh-discord
if [[ "$(docker inspect -f '{{.State.Running}}' "$container" 2>/dev/null)" != true ]]; then
  echo "dsh が動いていない（docker compose up -d で起こす）" >&2
  exit 1
fi
# 起動してから出た行だけを見る（前の起動のトークンを拾わないため）
since=$(docker inspect -f '{{.State.StartedAt}}' "$container")
token=$(docker logs --since "$since" "$container" 2>&1 | grep -o 'token=[A-Za-z0-9_-]*' | tail -1 | cut -d= -f2)
if [[ -z "$token" ]]; then
  echo "ログにトークンがまだ出ていない（起動直後なら数秒待つ）" >&2
  exit 1
fi
echo "https://${host}/?token=${token}"
