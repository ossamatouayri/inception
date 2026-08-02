# Use Debian as the base system.
FROM debian:bookworm

# Install the web server and clean package files.
RUN apt-get update \
    && apt-get install -y lighttpd \
    && rm -rf /var/lib/apt/lists/*

# Copy the website into the server folder.
COPY site/ /var/www/html/

# Run Lighttpd in the foreground.
CMD ["lighttpd", "-D", "-f", "/etc/lighttpd/lighttpd.conf"]
