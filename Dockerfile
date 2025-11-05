
# Use the official PHP-Apache image
FROM php:8.2-apache

# Set working directory inside the container
WORKDIR /var/www/html

# Copy all project files to the container
COPY . .

# Enable Apache mod_rewrite (useful for PHP apps)
RUN a2enmod rewrite

# Expose port 80 for web traffic
EXPOSE 80

# Start Apache server
CMD ["apache2-foreground"]
