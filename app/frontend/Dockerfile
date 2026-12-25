FROM nginxinc/nginx-unprivileged:1.27-alpine
LABEL maintainer="srinutechguru@gmail.com"
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY public/ /usr/share/nginx/html/
EXPOSE 8080
