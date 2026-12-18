FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="tasp-devops-webapp" \
      org.opencontainers.image.authors="kolia2975" \
      org.opencontainers.image.description="Custom TASP DevOps lab image (practical task 5)" \
      org.opencontainers.image.version="v1"

COPY default.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=10s --timeout=3s --retries=3 \
  CMD wget -qO- http://127.0.0.1/health || exit 1

CMD ["nginx", "-g", "daemon off;"]
