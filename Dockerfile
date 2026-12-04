FROM node:24-bookworm-slim

ENV DSH_HOME=/home/node/.dsh
ENV HERDR_ENV=1
ENV HERDR_SOCKET_PATH=/run/herdr/herdr.sock
ENV HERDR_BIN_PATH=/usr/local/bin/herdr

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       bash \
       ca-certificates \
       git \
       socat \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g pnpm @deepseek-ai/dsh@0.2.0-rc.2

RUN mkdir -p /home/node/.dsh /workspace /run/herdr \
    && chown -R node:node /home/node /workspace /run/herdr

USER node
WORKDIR /workspace

COPY --chmod=755 entrypoint.sh /usr/local/bin/entrypoint

EXPOSE 3080

ENTRYPOINT ["/usr/local/bin/entrypoint"]
