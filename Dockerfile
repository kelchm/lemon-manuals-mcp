FROM docker.io/oven/bun:1-alpine@sha256:7e147893b5d516a55e86dddb9e2613c9ff255533f43d88ae870f5fc86e897645
WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile --production
COPY src ./src
RUN mkdir -p /app/data && chown bun:bun /app/data
USER bun
EXPOSE 8787
ENTRYPOINT ["bun", "src/index.ts"]
