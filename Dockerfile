FROM node:22.14.0-slim

RUN apt-get update \
  && apt-get install --yes --no-install-recommends openssl \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN mkdir -p /app/data && chown node:node /app /app/data
USER node

COPY --chown=node:node package*.json ./
RUN npm ci

COPY --chown=node:node . .

RUN npx prisma generate

ENV NODE_ENV=production
ENV PORT=3000

EXPOSE 3000

CMD ["node", "server/index.js"]
