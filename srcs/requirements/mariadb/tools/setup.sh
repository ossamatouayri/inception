#!/bin/sh
set -eu

# Prepare the folders used by MariaDB.
mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld /var/lib/mysql

# Initialize MariaDB only on the first start.
if [ ! -d /var/lib/mysql/mysql ]; then
    mariadb-install-db --user=mysql --skip-test-db

    # Start MariaDB temporarily without network access.
    mariadbd --user=mysql --skip-networking &

    # Wait until MariaDB is ready.
    until mariadb-admin ping --silent; do
        sleep 1
    done

    # Create the database and users using values from .env.
    mariadb <<EOF
CREATE DATABASE \`${MYSQL_DATABASE}\`;
CREATE USER '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF

    # Stop the temporary MariaDB server.
    mariadb-admin -uroot -p"$MYSQL_ROOT_PASSWORD" shutdown
fi

# Start MariaDB normally.
exec mariadbd --user=mysql
