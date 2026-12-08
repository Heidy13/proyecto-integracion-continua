#!/usr/bin/env bash
set -euo pipefail

export COMPOSE_PROJECT_NAME="${COMPOSE_PROJECT_NAME:-proyecto-ci}"
export COMPOSE_PATH_SEPARATOR=":"
export COMPOSE_FILE="docker-compose.yml:docker-compose.ci.yml"

# Proteccion: nunca operar sobre el proyecto principal
if [ "$COMPOSE_PROJECT_NAME" = "proyecto-integracion-continua" ]; then
  echo "Nombre de proyecto no permitido para CI"; exit 1
fi

cleanup() { docker compose down -v --remove-orphans || true; }
trap cleanup EXIT

echo "== 1. Preparando variables de entorno =="
[ -f .env ] || cp .env.example .env
sed -i '/^APP_KEY=/d' .env
echo "APP_KEY=base64:$(openssl rand -base64 32)" >> .env

echo "== 2. Construyendo imagen =="
docker compose build app

echo "== 3. Levantando servicios =="
docker compose up -d --wait --wait-timeout 180 db app

echo "== 4. Esperando a la aplicacion =="
for i in $(seq 1 30); do
  if docker compose exec -T app curl -fsS -o /dev/null http://localhost/; then break; fi
  sleep 3
done

echo "== 5. GET / =="
CODE=$(docker compose exec -T app curl -s -o /dev/null -w '%{http_code}' http://localhost/)
echo "HTTP $CODE"
[ "$CODE" = "200" ]

echo "== 6. Resolucion DNS del servicio db =="
docker compose exec -T app getent hosts db

echo "== 7. Migraciones =="
docker compose exec -T app php artisan migrate:status

echo "== 8. Tablas en MySQL =="
docker compose exec -T db mysql -ularavel -psecret proyecto -e "SHOW TABLES;"

echo "== 9. Pruebas de Laravel =="
docker compose exec -T -e DB_CONNECTION=sqlite -e DB_DATABASE=:memory: app php artisan test

echo "== VALIDACION COMPLETA =="
