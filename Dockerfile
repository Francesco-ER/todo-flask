FROM python:3.12-alpine

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# Paquetes necesarios para compilar extensiones y conectarse a Postgres
RUN apk add --no-cache \
    gcc \
    musl-dev \
    linux-headers \
    postgresql-dev \
    python3-dev \
    libffi-dev \
    build-base \
    bash

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 5000

# Dev: levantamos el servidor de desarrollo de Flask.
# (en producción cambiaremos a Gunicorn)
CMD ["flask", "--app", "wsgi:app", "run", "--host", "0.0.0.0", "--port", "5000"]
