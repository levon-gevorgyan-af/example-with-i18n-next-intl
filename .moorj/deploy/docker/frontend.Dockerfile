# syntax=docker/dockerfile:1
# Production image for the "next-intl i18n Web App" service (Next.js 12 pages router).
# Build context is the repository root, so every COPY source below is resolved
# relative to that root.

FROM node:18-alpine AS builder
WORKDIR /app

# Install dependencies from the committed manifests first so the dependency layer
# is cached independently of application source changes.
COPY package.json package-lock.json ./
RUN npm install

# Copy the application source and build the production bundle.
COPY next.config.js ./
COPY pages ./pages
COPY components ./components
COPY messages ./messages
RUN npm run build

FROM node:18-alpine
WORKDIR /app
ENV NODE_ENV=production

# Install production dependencies only; no build tooling is retained in this stage.
COPY package.json package-lock.json ./
RUN npm install --omit=dev

# Copy the built application and the runtime configuration produced by the builder.
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/next.config.js ./next.config.js

EXPOSE 3000
CMD ["npm", "start"]
