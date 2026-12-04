FROM serversideup/php:8.1-fpm-nginx

# Image-processing extensions for character art and thumbnails
USER root
RUN install-php-extensions gd exif bcmath intl
USER www-data

COPY --chown=www-data:www-data . /var/www/html

RUN composer install --no-dev --optimize-autoloader --no-interaction --prefer-dist