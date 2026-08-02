# Use Debian as the base system.
FROM debian:bookworm

# Install PHP, MariaDB support, and curl.
RUN apt-get update \
    && apt-get install -y php-cli php-mysql curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Download Adminer into the web folder.
WORKDIR /var/www/html
RUN curl -fsSL https://www.adminer.org/latest-mysql-en.php -o index.php

# Run the PHP web server.
CMD ["php", "-S", "0.0.0.0:8080"]
