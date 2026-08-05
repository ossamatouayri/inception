#!/bin/sh
set -eu

mkdir -p /var/www/html
mkdir -p /var/run/vsftpd/empty

# Create the FTP user once.
if ! id "$FTP_USER" >/dev/null 2>&1; then
    useradd -d /var/www/html -s /bin/sh -g www-data "$FTP_USER"
fi

# Let WordPress and FTP share the files.
echo "$FTP_USER:$FTP_PASSWORD" | chpasswd
chown -R www-data:www-data /var/www/html
chmod -R g+rwX /var/www/html

# Start the FTP server.
exec vsftpd /etc/vsftpd.conf
