#include <stdio.h>
#include <fcgi_stdio.h>
#include <stdlib.h>

int main()
{
    while (FCGI_Accept() >= 0)
    {
        printf("Content-Type: text/html\r\n\r\n");
        printf("<h1>Hello, World!</h1>\n");
    }
    return 0;
}

// sudo apt-get install libfcgi-dev gcc spawn-fcgi

// gcc server.c -o server -lfcgi
// spawn-fcgi -p 8080 -n ./server

// cp /etc/nginx/fastcgi_params ./nginx/
// sudo nginx -p $(pwd)/nginx -c $(pwd)/nginx/nginx.conf