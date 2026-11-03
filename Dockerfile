FROM nginx:alpine

COPY app/src/main/assets/index.html /usr/share/nginx/html/index.html

EXPOSE 80
