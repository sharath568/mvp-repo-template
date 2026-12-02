.PHONY: up down test test-db lint demo

up:
	docker compose up -d --wait

down:
	docker compose down -v

lint:
	ruff check .

test:
	pytest -m "not db" -q

test-db:
	pytest -m db -q

demo:
	@echo "override in each project"
