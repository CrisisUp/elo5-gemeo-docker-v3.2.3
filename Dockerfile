FROM nginx:1.27-alpine
LABEL org.opencontainers.image.title="Gemeo Digital ELO5" org.opencontainers.image.version="3.2.2"
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://127.0.0.1/healthz || exit 1
