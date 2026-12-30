FROM nginx:alpine

LABEL maintainer="Abhishek Dilip Shelar"

WORKDIR /usr/share/nginx/html

COPY index.html .

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]