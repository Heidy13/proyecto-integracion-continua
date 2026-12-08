# Changelog

Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/)
y [Versionado Semántico](https://semver.org/lang/es/).

## [3.0.0] - 2026-12-08
### Añadido
- Script único de validación `ci/validar.sh` y override `docker-compose.ci.yml`.
- Jenkins con Docker CLI y Compose, sondeo `pollSCM` cada 5 minutos y pipeline que ejecuta la validación.
- Workflow de GitHub Actions con los jobs `build` y `publish` hacia GHCR.
- Configuración de CircleCI en `.circleci/config.yml`.
- Documentación de incidencias en `TROUBLESHOOTING.md`.
### Cambiado
- El servicio `jenkins` se construye desde `jenkins/Dockerfile` y accede al socket de Docker.
### Corregido
- Jenkins: error `not in a git directory` al ejecutar como root con volumen existente.
- Compose en Windows: separador de la variable `COMPOSE_FILE`.

## [2.0.0] - 2026-11-24
### Añadido
- Servicio Jenkins 2.580.2 en `docker-compose.yml` con volumen `datos_jenkins`.
- Job `verificar-repositorio` y pipeline `pipeline-verificacion` con `Jenkinsfile`.

## [1.0.0] - 2026-11-10
### Añadido
- Aplicación Laravel 13 (PHP 8.4) y MySQL 8 en dos contenedores comunicados por `red_proyecto`.
- Repositorio en GitHub.
