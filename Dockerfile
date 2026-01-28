# syntax=docker/dockerfile:1
FROM php:8.3-fpm-alpine

# System deps
RUN apk add --no-cache \
    bash curl git unzip icu-dev oniguruma-dev libzip-dev \
    sqlite sqlite-dev \
    && docker-php-ext-install intl mbstring pdo pdo_mysql pdo_sqlite zip opcache

# Install Composer (from official image)
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

# Copy app files
COPY . .

# Ensure writable dirs
RUN mkdir -p storage bootstrap/cache \
    && chown -R www-data:www-data /var/www/html \
    && chmod -R 775 storage bootstrap/cache

USER www-data

EXPOSE 9000
CMD ["php-fpm"]
