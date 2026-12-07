FROM serversideup/php:8.5-fpm-nginx

USER root

RUN install-php-extensions intl

RUN apt-get update \
    && apt-get install -y --no-install-recommends sqlite3 \
    && rm -rf /var/lib/apt/lists/*

USER www-data

WORKDIR /var/www/html

ENV HEALTHCHECK_PATH=/up
ENV PHP_OPCACHE_ENABLE=1

COPY --chown=www-data:www-data . .

RUN composer install \
    --no-dev \
    --optimize-autoloader \
    --no-interaction \
    --prefer-dist

RUN mkdir -p storage/sqlite \
    storage/app/public \
    storage/app/private \
    && php artisan storage:link
