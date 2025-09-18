# Makefile para To-Do App
# Simplifica comandos de Docker Compose en desarrollo y producción

DEV = docker compose -f docker-compose.dev.yml
PROD = docker compose -f docker-compose.prod.yml

# --- Desarrollo ---
up:
	$(DEV) up --build

down:
	$(DEV) down

logs:
	$(DEV) logs -f web

ps:
	$(DEV) ps

db:
	$(DEV) exec db psql -U $$POSTGRES_USER -d $$POSTGRES_DB

# --- Producción ---
prod-up:
	$(PROD) up -d --build

prod-down:
	$(PROD) down

prod-logs:
	$(PROD) logs -f

prod-ps:
	$(PROD) ps
