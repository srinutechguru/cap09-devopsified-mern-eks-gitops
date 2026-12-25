FROM node:20-alpine AS deps
WORKDIR /app
COPY package*.json ./
RUN npm install --omit=dev

FROM node:20-alpine
LABEL maintainer="srinutechguru@gmail.com"
RUN addgroup -S stggroup && adduser -S stguser -G stggroup
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY package.json ./
COPY src ./src
RUN chown -R stguser:stggroup /app
USER stguser
EXPOSE 5000
HEALTHCHECK --interval=15s --timeout=3s CMD wget -qO- http://localhost:5000/health || exit 1
CMD ["node", "src/server.js"]
