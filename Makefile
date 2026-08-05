COMPOSE := docker compose -f srcs/docker-compose.yml
DATA_DIR := /home/ostouayr/data

all: up

up:
	mkdir -p $(DATA_DIR)/mariadb $(DATA_DIR)/wordpress
	$(COMPOSE) up -d --build

down:
	$(COMPOSE) down

logs:
	$(COMPOSE) logs -f

ps:
	$(COMPOSE) ps

clean:
	$(COMPOSE) down --rmi local --volumes --remove-orphans

re: clean up

.PHONY: all up down logs ps clean re
