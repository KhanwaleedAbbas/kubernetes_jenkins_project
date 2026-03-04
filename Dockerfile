FROM httpd:2.4-alpine

WORKDIR /usr/local/apache2/htdocs/

COPY viking.zip .

RUN apk add --no-cache unzip \
    && unzip viking.zip \
    && cp -r viking/* . \
    && rm -rf viking viking.zip

EXPOSE 80

CMD ["httpd-foreground"]
