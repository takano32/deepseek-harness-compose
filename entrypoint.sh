#!/usr/bin/env bash
set -Eeuo pipefail

# DSH 自体はコンテナ内の loopback で待ち受ける。
# socat で Docker の公開ポートから転送する。
socat \
  TCP-LISTEN:3080,bind=0.0.0.0,reuseaddr,fork \
  TCP:127.0.0.1:3081 &

# 外から名前で来るとき（Caddy 経由など）は、その名前を /api の検査に通す。
# DSH_TRUSTED_HOSTS に空白区切りで並べる（例: dsh.example.com）。
trusted=()
for h in ${DSH_TRUSTED_HOSTS:-}; do
  trusted+=(--trusted-host "$h")
done

exec dsh web \
  --no-open \
  --host 127.0.0.1 \
  --port 3081 \
  "${trusted[@]}"

