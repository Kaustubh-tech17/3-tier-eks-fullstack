FROM php:8.0-apache

# Copy app
COPY src/ /var/www/html/

# Install mysqli extension
RUN docker-php-ext-install mysqli

# Ensure permissions (optional)
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80
CMD ["apache2-foreground"]
