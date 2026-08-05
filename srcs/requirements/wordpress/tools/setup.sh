#!/bin/sh
set -eu

mkdir -p /var/www/html
cd /var/www/html

if [ ! -f wp-load.php ]; then
    wp core download --allow-root
fi

if [ ! -f wp-config.php ]; then
    wp config create \
        --dbname="$MYSQL_DATABASE" \
        --dbuser="$MYSQL_USER" \
        --dbpass="$MYSQL_PASSWORD" \
        --dbhost=mariadb \
        --allow-root
fi

wp config set WP_REDIS_HOST redis --allow-root

until wp db check --allow-root >/dev/null 2>&1; do
    sleep 2
done

if ! wp core is-installed --allow-root; then
    wp core install \
        --url="$WORDPRESS_URL" \
        --title="$WORDPRESS_TITLE" \
        --admin_user="$WORDPRESS_ADMIN_USER" \
        --admin_password="$WORDPRESS_ADMIN_PASSWORD" \
        --admin_email="$WORDPRESS_ADMIN_EMAIL" \
        --allow-root
fi

if ! wp plugin is-installed redis-cache --allow-root; then
    wp plugin install redis-cache --allow-root
fi

wp plugin activate redis-cache --allow-root
wp redis enable --allow-root

# Allow PHP and FTP to update shared WordPress files.
chown -R www-data:www-data /var/www/html
chmod -R g+rwX /var/www/html

mkdir -p /run/php
exec php-fpm8.2 -F
