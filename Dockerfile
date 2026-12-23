
FROM nginx:alpine

# Copy website files into Nginx
COPY . /usr/share/nginx/html/

# Change Nginx port from 80 to 3000
RUN sed -i 's/listen[[:space:]]*80;/listen 3000;/' /etc/nginx/conf.d/default.conf

EXPOSE 3000

CMD ["nginx", "-g", "daemon off;"]
