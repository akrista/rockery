FROM node:22-slim AS builder

# Install git so `npx quartz plugin install` can fetch community plugins
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/src/app
COPY package.json package-lock.json* quartz.lock.json quartz.config.yaml ./
COPY quartz/ ./quartz/
RUN npm ci && npx quartz plugin install

FROM node:22-slim

# Install git for created-modified-date plugin (git priority) and in-container plugin management
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates \
  && rm -rf /var/lib/apt/lists/* \
  && git config --system --add safe.directory /usr/src/app

WORKDIR /usr/src/app
COPY --from=builder --chown=node:node /usr/src/app/node_modules ./node_modules
COPY --from=builder --chown=node:node /usr/src/app/.quartz ./.quartz
COPY --chown=node:node . .
RUN mkdir -p public .quartz-cache quartz/.quartz-cache \
  && chown node:node /usr/src/app public .quartz-cache quartz/.quartz-cache

USER node

EXPOSE 8080

CMD ["npx", "quartz", "build", "--serve", "--watch", "--port", "8080", "--wsPort", "8080"]
