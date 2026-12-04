#!/usr/bin/env bash
#!/usr/binenv bash
set -Eeuo pipefail

# DSH 自体はコンテナ内の loopback で待ち受ける。
# socat で Docker の公開ポートから転送する。
socat \
  TCP-LISTEN:3080,bind=0.0.0.0,reuseaddr,fork \
  TCP:127.0.0.1:3081 &

exec dsh web \
  --no-open \
  --host 127.0.0.1 \
  --port 3081

