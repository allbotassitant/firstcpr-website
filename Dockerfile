FROM nginx:alpine

COPY index.html /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/templates/default.conf.template

# Create startup script to substitute env vars
RUN echo '#!/bin/sh' > /start.sh &&     echo 'envsubst "${PORT}" < /etc/nginx/templates/default.conf.template > /etc/nginx/conf.d/default.conf' >> /start.sh &&     echo 'nginx -g "daemon off;"' >> /start.sh &&     chmod +x /start.sh

CMD ["/start.sh"]
