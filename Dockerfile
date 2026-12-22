FROM php:8.6.1-fpm-alpine

RUN apk add --no-cache bash openssl unzip vim icu-libs icu-data-full libpng libzip oniguruma \
    && apk add --no-cache --virtual .build-deps icu-dev libpng-dev libzip-dev oniguruma-dev zlib-dev \
    && docker-php-ext-install -j"$(nproc)" gd intl mbstring zip \
    && apk del .build-deps

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

WORKDIR /var/www
