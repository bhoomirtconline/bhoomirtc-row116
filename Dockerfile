FROM nginx:alpine
COPY . /usr/share/nginx/html/
RUN rm -f /usr/share/nginx/html/Dockerfile && printf 'server {\n listen 8080;\n server_name _;\n root /usr/share/nginx/html;\n index index.html;\n location / {\n try_files $uri $uri/ =404;\n }\n}\n' > /etc/nginx/conf.d/default.conf
EXPOSE 8080
USER root
CMD ["nginx", "-g", "daemon off;"]
