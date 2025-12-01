# Copyright The OpenTelemetry Authors
# SPDX-License-Identifier: Apache-2.0

# Adapted for standalone repository structure
FROM docker.io/library/node:22-slim AS builder

WORKDIR /app

# Copy package files (adapted for standalone repo - files are at root level)
COPY ./package.json package.json
COPY ./package-lock.json package-lock.json

RUN npm ci

# Copy source files (adapted for standalone repo - files are at root level)
COPY ./components/ components/
COPY ./gateways/ gateways/
COPY ./pages/ pages/
COPY ./protos/ protos/
COPY ./providers/ providers/
COPY ./services/ services/
COPY ./styles/ styles/
COPY ./types/ types/

COPY ./utils/enums/ utils/enums/
COPY ./utils/telemetry/ utils/telemetry/
COPY ./utils/imageLoader.js utils/imageLoader.js
COPY ./utils/Request.ts utils/Request.ts

COPY ./next.config.js next.config.js
COPY ./tsconfig.json tsconfig.json

RUN npm run build

# -----------------------------------------------------------------------------

FROM docker.io/library/node:22-slim AS deps

WORKDIR /app

# Copy package files (adapted for standalone repo)
COPY ./package.json package.json
COPY ./package-lock.json package-lock.json

RUN npm ci --omit=dev

# -----------------------------------------------------------------------------

FROM gcr.io/distroless/nodejs22-debian12:nonroot

WORKDIR /app

COPY --from=builder /app/.next/standalone/ ./
COPY --from=builder /app/.next/static/ .next/static/

COPY --from=deps /app/node_modules/ node_modules/

# Copy public directory (adapted for standalone repo)
COPY ./public/ public/

# Copy Instrumentation.js (adapted for standalone repo)
COPY ./utils/telemetry/Instrumentation.js Instrumentation.js

EXPOSE ${FRONTEND_PORT}

CMD ["--require=./Instrumentation.js", "server.js"]
