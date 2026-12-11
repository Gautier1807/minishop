
FROM nginxinc/nginx-unprivileged:1.31-alpine

# Passage temporaire en administrateur pour mettre à jour Alpine
USER root
RUN apk upgrade --no-cache

# Retour à l'utilisateur non privilégié de NGINX
USER nginx

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY index.html contact.html /usr/share/nginx/html/
COPY css /usr/share/nginx/html/css
COPY images /usr/share/nginx/html/images

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s \
  CMD ["wget", "-q", "--spider", "http://localhost:8080/healthz"]

