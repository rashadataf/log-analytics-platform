# Dockerfile for NestJS Monorepo

# 1. Base stage for installing dependencies
FROM node:20-alpine AS base
WORKDIR /usr/src/app
RUN npm i -g @nestjs/cli

# 2. Dependencies stage for caching node_modules
FROM base AS dependencies
COPY package.json package-lock.json ./
RUN npm ci

# 3. Build stage for compiling the TypeScript code
FROM dependencies AS builder
COPY --from=dependencies /usr/src/app/node_modules ./node_modules
COPY . .
# The --ignore "apps/log-analytics-platform" is optional if you delete the default app
RUN npx nest build --ignore "apps/log-analytics-platform"

# 4. Production stage with the final running app
FROM node:20-alpine AS production
ARG APP_NAME=gateway # Default to gateway, can be overridden
WORKDIR /usr/src/app

# Copy production dependencies
COPY --from=dependencies /usr/src/app/node_modules ./node_modules
COPY package.json .

# Copy compiled code for the specific app
COPY --from=builder /usr/src/app/dist/apps/${APP_NAME} ./dist

# Set the command to run the specified application
CMD ["node", "dist/main.js"]
