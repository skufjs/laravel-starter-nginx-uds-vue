# ==============================================================================
# Образ Nginx (Laravel API)
# ==============================================================================
# Context: папка api/
# Stages:
#   nginx-base   — Nginx с нашими настройками
#   development  — код монтируется с хоста
#   production   — папка public/ внутри образа
# ==============================================================================

FROM nginx:1.31.11-alpine AS nginx-base

# Сокет PHP-FPM принадлежит группе www-data: даём Nginx доступ к ней
RUN set -eux; \
    addgroup -g 82 -S www-data 2>/dev/null || true; \
    addgroup nginx www-data

WORKDIR /var/www/laravel
COPY docker/nginx/conf.d/laravel.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

FROM nginx-base AS development

FROM nginx-base AS production

COPY public ./public
RUN ln -s /var/www/laravel/storage/app/public public/storage
