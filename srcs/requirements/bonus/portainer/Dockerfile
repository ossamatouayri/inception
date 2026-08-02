# Use Debian as the base system.
FROM debian:bookworm

# Download and extract Portainer LTS.
RUN apt-get update \
    && apt-get install -y curl ca-certificates \
    && curl -fsSL https://github.com/portainer/portainer/releases/download/2.39.2/portainer-2.39.2-linux-amd64.tar.gz -o /tmp/portainer.tar.gz \
    && tar -xzf /tmp/portainer.tar.gz -C /opt \
    && rm -rf /tmp/portainer.tar.gz /var/lib/apt/lists/*

# Start Portainer and store its data in /data.
WORKDIR /opt/portainer
CMD ["./portainer", "--data", "/data"]
