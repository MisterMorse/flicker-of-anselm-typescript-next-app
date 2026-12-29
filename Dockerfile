# Next.js app image: runs `next start` on port 3000.
# nginx runs in its own container (see nginx/Dockerfile) and proxies to this one.
#
#   Example, using flicker-app tag.
#   docker build -t flicker-app .
#   docker run -d --name app --network flicker --restart unless-stopped flicker-app
#
# The container name "app" is what nginx looks up on the "flicker" network.
# No ports are published: only nginx can reach it.

# Stage 1: install dependencies and build (Next 16 needs Node >= 20.9)
FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# Stage 2: run
FROM node:22-alpine
WORKDIR /app
ENV NODE_ENV=production \
    PORT=3000 \
    HOSTNAME=0.0.0.0
COPY --from=build /app/package*.json ./
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/public ./public
COPY --from=build /app/next.config.ts ./next.config.ts
# Make sure .next is writable by the runtime user (Next writes its cache
# there). Change ownership to node, who we know will execute.
COPY --from=build --chown=node:node /app/.next ./.next
USER node
EXPOSE 3000
CMD ["npx", "next", "start"]
