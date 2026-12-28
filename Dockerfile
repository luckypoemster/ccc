# Used by orkestr. Saber writes the finished site to public/ (not .saber/).
FROM node:18.20.5-bookworm-slim AS builder
WORKDIR /app
COPY . .
RUN yarn install --frozen-lockfile --non-interactive && yarn build && test -f public/index.html

FROM nginx:1.27.4-alpine
COPY --from=builder /app/public /usr/share/nginx/html
RUN printf '%s\n' 'worker_processes auto;' 'pid /tmp/nginx.pid;' 'error_log /dev/stderr warn;' 'events { worker_connections 1024; }' 'http {' 'include /etc/nginx/mime.types;' 'default_type application/octet-stream;' 'access_log /dev/stdout;' 'sendfile on;' 'keepalive_timeout 65;' 'absolute_redirect off;' 'client_body_temp_path /tmp/nginx-client-body;' 'proxy_temp_path /tmp/nginx-proxy;' 'fastcgi_temp_path /tmp/nginx-fastcgi;' 'uwsgi_temp_path /tmp/nginx-uwsgi;' 'scgi_temp_path /tmp/nginx-scgi;' 'server {' 'listen 0.0.0.0:8080;' 'server_name _;' 'root /usr/share/nginx/html;' 'index index.html;' 'location = /feed { try_files /feed/atom.xml =404; }' 'location / { try_files $uri $uri/ $uri.html =404; }' 'error_page 404 /404.html;' '}' '}' > /etc/nginx/nginx.conf && mkdir -p /tmp/nginx-client-body /tmp/nginx-proxy /tmp/nginx-fastcgi /tmp/nginx-uwsgi /tmp/nginx-scgi && chown -R nginx:nginx /tmp
USER nginx
EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]
