# Static PWA, served by unprivileged nginx (port 8080). No PHP, no database: see CLAUDE.md "Abweichungen".
# --- Stage 1: self-hosted fonts from npm ---
FROM node:22-alpine AS fonts
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY scripts ./scripts
RUN npm run fonts

# --- Stage 2: runtime ---
FROM nginxinc/nginx-unprivileged:mainline-alpine

ARG GIT_SHA=unknown

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --chown=nginx:nginx public/ /usr/share/nginx/html/
COPY --chown=nginx:nginx --from=fonts /app/public/fonts /usr/share/nginx/html/fonts
USER root
# Pull in Alpine security fixes that are newer than the base image (Trivy gate).
RUN apk upgrade --no-cache
RUN echo "${GIT_SHA}" > /usr/share/nginx/html/VERSION_HASH
USER nginx

EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --retries=3 CMD wget -q -O /dev/null http://127.0.0.1:8080/up || exit 1
