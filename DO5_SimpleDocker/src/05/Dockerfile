FROM debian:latest

ENV DOCKER_CONTENT_TRUST=1

WORKDIR /app

USER root

RUN apt-get update \
    && apt-get install -y --no-install-recommends nginx gcc spawn-fcgi libfcgi-dev libc6-dev \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /var/lib/nginx/body /var/lib/nginx/fastcgi /var/lib/nginx/proxy /var/cache/nginx /var/log/nginx \
    && chown -R www-data:www-data /var/lib/nginx /var/cache/nginx /var/log/nginx \
    && mkdir -p /run \
    && touch /run/nginx.pid \
    && chown www-data:www-data /run/nginx.pid

COPY ./nginx/nginx.conf server.c entrypoint.sh /tmp/

RUN mv /tmp/nginx.conf /etc/nginx/ \
    && mv /tmp/server.c /app/ \
    && mv /tmp/entrypoint.sh /app/ \
    && gcc /app/server.c -o /app/server -lfcgi \
    && chmod +x /app/entrypoint.sh \
    && chmod u-s /usr/bin/passwd \
    && chmod u-s /bin/su \
    && chmod u-s /bin/umount \
    && chmod u-s /usr/bin/gpasswd \
    && chmod u-s /usr/bin/chsh \
    && chmod u-s /usr/bin/chfn \
    && chmod u-s /usr/bin/newgrp \
    && chmod g-s /usr/bin/chage \
    && chmod g-s /usr/bin/expiry \
    && chmod u-s /bin/mount \
    && chmod g-s /usr/sbin/unix_chkpwd

USER www-data

HEALTHCHECK --interval=5m --timeout=3s \
    CMD curl -f http://localhost/ || exit 1

CMD ["./entrypoint.sh"]

#export DOCKER_CONTENT_TRUST=1