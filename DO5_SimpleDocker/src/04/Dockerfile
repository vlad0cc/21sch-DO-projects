FROM nginx:latest

WORKDIR /app

COPY ./nginx/nginx.conf server.c entrypoint.sh /tmp/

RUN mv /tmp/nginx.conf /etc/nginx/ && \
    mv /tmp/server.c /app/ && \
    mv /tmp/entrypoint.sh /app/ && \
    rm -rf /tmp/* && \
    apt-get update && \
    apt-get install -y gcc spawn-fcgi libfcgi-dev && \
    gcc server.c -o server -lfcgi && \ 
    chmod +x /app/entrypoint.sh

CMD [ "./entrypoint.sh" ]