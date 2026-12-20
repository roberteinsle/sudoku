# Static PWA, served by unprivileged nginx (port 8080). No PHP, no database: see CLAUDE.md "Abweichungen".
FROM nginxinc/nginx-unprivileged:mainline-alpine

ARG GIT_SHA=unknown

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --chown=nginx:nginx public/ /usr/share/nginx/html/
USER root
# Pull in Alpine security fixes that are newer than the base image (Trivy gate).
RUN apk upgrade --no-cache
RUN echo "${GIT_SHA}" > /usr/share/nginx/html/VERSION_HASH
USER nginx

EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --retries=3 CMD wget -q -O /dev/null http://127.0.0.1:8080/up || exit 1
