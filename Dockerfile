FROM nginx:latest

LABEL maintainer="Marco Tondi"

WORKDIR /usr/share/nginx/html

COPY . /usr/share/nginx/html

RUN chmod 755 -R /usr/share/nginx/html

EXPOSE 80 443

ENTRYPOINT ["nginx"]
# Parametros extras para o entrypoint
CMD ["-g", "daemon off;"]