FROM nginx:alpine

LABEL org.opencontainers.image.title="ai-sw-workstation-demo"
LABEL org.opencontainers.image.description="Static NGINX site for Docker workstation assignment"

COPY app/ /usr/share/nginx/html/

EXPOSE 80

