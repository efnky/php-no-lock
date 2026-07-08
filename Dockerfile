FROM php:8.2-cli-alpine AS builder
WORKDIR /app
COPY composer.json ./
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer && \
    composer install --no-dev --optimize-autoloader --no-interaction

FROM php:8.2-cli-alpine
WORKDIR /app
COPY --from=builder /app/vendor ./vendor
COPY . .
EXPOSE 8000
USER nobody
CMD ["php", "-S", "0.0.0.0:8000", "-t", "."]