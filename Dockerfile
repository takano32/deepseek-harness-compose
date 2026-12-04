FROM node:24-bookworm-slim

ENV DSH_HOME=/home/node/.dsh

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       bash \
       ca-certificates \
       git \
       socat \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g pnpm @deepseek-ai/dsh@0.2.0-rc.2

RUN mkdir -p /home/node/.dsh /workspace \
    && chown -R node:node /home/node /workspace

USER node
WORKDIR /workspace

COPY --chmod=755 entrypoint.sh /usr/local/bin/entrypoint

EXPOSE 3080

ENTRYPOINT ["/usr/local/bin/entrypoint"]
