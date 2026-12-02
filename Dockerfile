FROM nginx:1.27-alpine

# Sustituye la configuración por defecto por una adaptada a PWA
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copia solo los activos estáticos de la app
COPY index.html manifest.json sw.js /usr/share/nginx/html/
COPY icons/ /usr/share/nginx/html/icons/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1/health || exit 1
