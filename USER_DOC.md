# User guide

## Start and stop

From the repository root:

```sh
make          # build and start
make ps       # check status
make logs     # follow logs
make down     # stop without deleting data
```

All containers should show `Up` in `make ps`.

## Access the services

Ensure `/etc/hosts` contains:

```text
127.0.0.1 ostouayr.42.fr
```

| Service | Address |
|---|---|
| WordPress | `https://ostouayr.42.fr` |
| WordPress admin | `https://ostouayr.42.fr/wp-admin` |
| Static website | `http://localhost:8080` |
| Adminer | `http://localhost:8081` |
| Portainer | `https://localhost:9443` |
| FTP | `ftp://localhost:21` |

A self-signed certificate warning is normal for HTTPS services.

For Adminer, use `mariadb` as the database server. For FTP, use the `FTP_USER`
and `FTP_PASSWORD` values from `srcs/.env`.

## Credentials

Credentials are configured in `srcs/.env`. The file contains the WordPress,
MariaDB, and FTP settings. Keep it private, restrict its permissions, and never
commit real passwords.

After changing credentials, recreate the affected containers:

```sh
docker compose -f srcs/docker-compose.yml up -d --force-recreate
```

MariaDB and WordPress initialization values are applied only on their first
start. Changing `.env` does not replace accounts already stored in persistent
data.

## Basic checks

```sh
make ps
curl -kI https://ostouayr.42.fr
docker compose -f srcs/docker-compose.yml logs --tail=50 nginx wordpress mariadb
docker volume ls
```

If Portainer reports a security timeout before initial setup, restart it:

```sh
docker compose -f srcs/docker-compose.yml restart portainer
```
