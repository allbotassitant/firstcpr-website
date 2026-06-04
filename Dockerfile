FROM nginx:alpine

COPY index.html /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/templates/default.conf.template

RUN printf '#!/bin/sh\nenvsubst '$PORT' < /etc/nginx/templates/default.conf.template > /etc/nginx/conf.d/default.conf\nnginx -g 'daemon off;'\n' > /start.sh && chmod +x /start.sh

CMD ["/start.sh"]
