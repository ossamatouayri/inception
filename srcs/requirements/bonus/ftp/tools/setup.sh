#!/bin/sh
set -eu

mkdir -p /var/www/html
mkdir -p /var/run/vsftpd/empty

# Create the FTP user once.
if ! id "$FTP_USER" >/dev/null 2>&1; then
    useradd -d /var/www/html -s /bin/sh "$FTP_USER"
fi

# Set the password and WordPress folder owner.
echo "$FTP_USER:$FTP_PASSWORD" | chpasswd
chown -R "$FTP_USER:$FTP_USER" /var/www/html

# Start the FTP server.
exec vsftpd /etc/vsftpd.conf
