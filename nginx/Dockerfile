# syntax=docker/dockerfile:1
# ビルドコンテキストはリポジトリルート (docker-compose.yml 参照)

# ---- フロントエンドのビルド ---------------------------------------------------
FROM node:22-alpine AS frontend-build
WORKDIR /app

COPY frontend/package.json frontend/package-lock.json ./
RUN --mount=type=cache,target=/root/.npm npm ci

COPY frontend/ ./

# API は nginx 経由の同一オリジンで呼ぶので、空 (= 相対パス /api/...) をデフォルトにする
ARG VITE_API_ORIGIN=
ENV VITE_API_ORIGIN=${VITE_API_ORIGIN}
RUN npm run build

# ---- 配信用 nginx -----------------------------------------------------------
FROM nginx:1.27-alpine

# conf.d/default.conf を差し替える (http コンテキストに include される)
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY --from=frontend-build /app/dist /usr/share/nginx/html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null http://127.0.0.1/healthz || exit 1
