*This project has been created as part of the 42 curriculum by ostouayr.*

# Inception

## Description

Inception builds a small Docker Compose infrastructure. Each service has its own
Dockerfile and runs in a dedicated container on the `inception` network.

Mandatory services:

- Nginx with TLS 1.2/1.3 on port 443
- WordPress with PHP-FPM
- MariaDB
- Persistent WordPress and MariaDB data

Bonus services:

- Redis cache
- FTP server for the WordPress volume
- Static website
- Adminer
- Portainer

### Design choices

- **Containers vs virtual machines:** containers share the host kernel and are
  lightweight; virtual machines run a complete guest OS and kernel.
- **Secrets vs environment variables:** secrets are mounted as protected files;
  environment variables are simpler but can be visible through container
  inspection. Sensitive local files must never be committed.
- **Docker network vs host network:** the bridge network isolates services and
  provides DNS using service names. Host networking removes that isolation.
- **Volumes vs bind mounts:** Docker manages named volumes internally. Bind
  mounts store data at an explicit host path. This project bind-mounts WordPress
  and MariaDB data under `/home/ostouayr/data`.

## Instructions

Add the local domain to `/etc/hosts`:

```text
127.0.0.1 ostouayr.42.fr
```

Set the required values in `srcs/.env`, then build and start the project:

```sh
make
```

Useful commands:

```sh
make ps       # show containers
make logs     # follow logs
make down     # stop the project
make clean    # remove containers, local images, networks and Docker volumes
make re       # clean and rebuild
```

Main URLs:

- WordPress: `https://ostouayr.42.fr`
- WordPress administration: `https://ostouayr.42.fr/wp-admin`
- Static website: `http://localhost:8080`
- Adminer: `http://localhost:8081`
- Portainer: `https://localhost:9443`

The Nginx and Portainer certificates are self-signed, so a browser warning is
expected.

## Resources

- [Docker documentation](https://docs.docker.com/)
- [Docker Compose documentation](https://docs.docker.com/compose/)
- [Nginx documentation](https://nginx.org/en/docs/)
- [WordPress CLI documentation](https://developer.wordpress.org/cli/commands/)
- [MariaDB documentation](https://mariadb.com/kb/en/documentation/)

AI was used to explain infrastructure concepts, review configuration behavior,
and help prepare concise documentation. All generated material was checked
against the project files and tested commands.
