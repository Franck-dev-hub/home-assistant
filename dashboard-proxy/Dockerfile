FROM node:26-alpine
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev --no-update-notifier
COPY server.js ./
EXPOSE 4000
CMD ["node", "server.js"]
