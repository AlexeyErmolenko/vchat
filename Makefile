DOCKER_COMPOSE=$(if $(shell which docker-compose),docker-compose,docker compose)

create-app-files:
	$(DOCKER_COMPOSE) run --rm app composer create-project laravel/laravel .

build:
	${DOCKER_COMPOSE} build app

run:
	${DOCKER_COMPOSE} -p chat up -d

stop:
	${DOCKER_COMPOSE} -p chat kill

shell:
	$(DOCKER_COMPOSE) -p chat exec app bash
