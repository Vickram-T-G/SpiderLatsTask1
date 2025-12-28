FROM node:18-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci --include=dev

COPY . .


FROM node:18-alpine AS runtime

RUN apk add --no-cache curl wget dumb-init && \
    rm -rf /var/cache/apk/*

RUN addgroup -g 1001 -S appgroup && \
    adduser -S -u 1001 -G appgroup appuser

WORKDIR /app

COPY --from=builder --chown=appuser:appgroup /app/node_modules ./node_modules

COPY --from=builder --chown=appuser:appgroup /app/package*.json ./
COPY --from=builder --chown=appuser:appgroup /app ./

RUN mkdir -p /app/logs /app/tmp && \
    chown -R appuser:appgroup /app

ENV NODE_ENV=production \
    APP_PORT=3000 \
    npm_config_update_notifier=false

EXPOSE ${APP_PORT}

USER appuser

HEALTHCHECK --interval=30s --timeout=5s --start-period=40s --retries=3 \
    CMD curl --fail --silent --max-time 3 http://localhost:${APP_PORT}/health || exit 1

ENTRYPOINT ["dumb-init", "--"]
CMD ["node", "server.js"]


