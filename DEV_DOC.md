# Developer guide

## Prerequisites

- Linux host or virtual machine
- Docker Engine
- Docker Compose v2 (`docker compose`)
- GNU Make
- Ports `21`, `443`, `8080`, `8081`, `9443`, and `21000-21010` available
- Permission to create `/home/ostouayr/data`

## Setup

Add the domain to `/etc/hosts`:

```text
127.0.0.1 ostouayr.42.fr
```

Configure `srcs/.env` with these variables:

```text
WORDPRESS_URL
WORDPRESS_TITLE
WORDPRESS_ADMIN_USER
WORDPRESS_ADMIN_PASSWORD
WORDPRESS_ADMIN_EMAIL
MYSQL_DATABASE
MYSQL_USER
MYSQL_PASSWORD
MYSQL_ROOT_PASSWORD
FTP_USER
FTP_PASSWORD
```

The WordPress administrator name must not contain `admin`.

Build and deploy:

```sh
make
```

## Makefile and Compose commands

| Command | Purpose |
|---|---|
| `make up` | Create data directories, build images, and start services |
| `make down` | Stop and remove containers and the network |
| `make ps` | Show service status |
| `make logs` | Follow service logs |
| `make clean` | Remove containers, local images, networks, and Docker volumes |
| `make re` | Clean, rebuild, and restart everything |

Direct Compose examples:

```sh
docker compose -f srcs/docker-compose.yml config
docker compose -f srcs/docker-compose.yml build nginx
docker compose -f srcs/docker-compose.yml up -d nginx
docker compose -f srcs/docker-compose.yml logs -f wordpress
```

## Architecture

All services use the `inception` bridge network. Docker DNS resolves service
names such as `wordpress`, `mariadb`, and `redis`.

| Service | Internal role | Published port |
|---|---|---|
| Nginx | TLS termination and WordPress frontend | `443` |
| WordPress | PHP-FPM application | none (`9000` internal) |
| MariaDB | Persistent database | none (`3306` internal) |
| Redis | WordPress object cache | none (`6379` internal) |
| FTP | WordPress file access | `21`, `21000-21010` |
| Static website | Lighttpd site | `8080` |
| Adminer | Database administration | `8081` |
| Portainer | Docker administration | `9443` |

## Data persistence

- MariaDB: `/home/ostouayr/data/mariadb` mounted at `/var/lib/mysql`
- WordPress: `/home/ostouayr/data/wordpress` mounted at `/var/www/html`
- Portainer: Docker named volume `srcs_portainer_data` mounted at `/data`

`make down` preserves all data. `make clean` removes the Portainer named volume,
but the MariaDB and WordPress bind-mounted files remain on the host. To perform a
complete reset, stop the project and deliberately clear the two host data
directories before rebuilding.

When changing a Dockerfile or configuration file, rebuild the relevant service:

```sh
docker compose -f srcs/docker-compose.yml up -d --build SERVICE
```
