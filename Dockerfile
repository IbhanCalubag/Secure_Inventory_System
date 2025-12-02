# Use official PHP + Apache image
FROM php:8.2-apache

# Enable SQLite PDO support
RUN docker-php-ext-install pdo pdo_sqlite

# Enable Apache mod_rewrite (important for routing)
RUN a2enmod rewrite

# Copy all project files into Apache directory
COPY . /var/www/html/

# Set file permissions so SQLite database is writable
RUN chmod -R 777 /var/www/html/

# Expose port 80 to the web
EXPOSE 80
