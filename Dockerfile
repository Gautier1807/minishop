FROM nginxinc/nginx-unprivileged:1.31-alpine
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY index.html contact.html /usr/share/nginx/html/
COPY css /usr/share/nginx/html/css
COPY images /usr/share/nginx/html/images
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s \
  CMD ["wget", "-q", "--spider", "http://localhost:8080/healthz"]
