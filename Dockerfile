FROM node:18-alpine
WORKDIR /app

# Install only production dependencies
COPY package*.json ./
RUN npm ci --only=production

COPY . .
ENV NODE_ENV=production
EXPOSE 3000
CMD ["node", "server.js"]
