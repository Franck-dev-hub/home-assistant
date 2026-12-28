FROM node:26-alpine AS deps
WORKDIR /app
COPY package.json pnpm-lock.yaml ./
# Node 25+ no longer bundles corepack: install the pnpm pinned in packageManager
RUN npm install -g --no-update-notifier "$(node -p "require('./package.json').packageManager")"
RUN pnpm install --frozen-lockfile

FROM deps AS build-stage
COPY . .
RUN pnpm build

FROM nginx:alpine
COPY --from=build-stage /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
