FROM nginx:alpine

LABEL maintainer="DevOps Hero"
LABEL description="Comic-style DevOps landing page"

# Copy custom nginx config
COPY nginx.conf /etc/nginx/nginx.conf

# Copy landing page
COPY devops-comic-landing.html /usr/share/nginx/html/index.html

# Expose port
EXPOSE 80

# Healthcheck
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --quiet --tries=1 --spider http://localhost/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
