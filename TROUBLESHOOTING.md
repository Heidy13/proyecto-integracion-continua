# Solución de problemas

## 1. Git Bash cambia las rutas de los comandos de Docker
- **Síntoma:** `cat: 'C:/Program Files/Git/var/jenkins_home/...': No such file or directory`.
- **Causa:** Git Bash convierte rutas que empiezan por `/` en rutas de Windows.
- **Solución:** duplicar la barra inicial (`//var/...`) o anteponer `MSYS_NO_PATHCONV=1`.

## 2. Compose no encuentra los archivos de `COMPOSE_FILE` en Windows
- **Síntoma:** `compose file "docker-compose.yml:docker-compose.ci.yml" ... cannot find the file`.
- **Causa:** en Windows el separador por defecto es `;`.
- **Solución:** `export COMPOSE_PATH_SEPARATOR=":"` antes de definir `COMPOSE_FILE`.

## 3. Jenkins falla con `fatal: not in a git directory`
- **Causa:** al ejecutar Jenkins como root, los directorios del volumen pertenecen a otro usuario y Git los rechaza.
- **Solución:** `git config --system --add safe.directory '*'` en `jenkins/Dockerfile` y reconstruir solo Jenkins.

## 4. Archivo SQLite versionado por error
- **Síntoma:** archivo `proyecto` (98 KB) en la raíz del repositorio.
- **Solución:** `git rm --cached proyecto` y agregar `/proyecto` al `.gitignore`.

## 5. Caracteres extraños en la consola de Jenkins
- **Síntoma:** secuencias como `[30;42;1m` en la salida de las pruebas.
- **Causa:** Jenkins no interpreta los colores ANSI.
- **Solución (no aplicada):** ejecutar `php artisan test --no-ansi`.

## Recomendación general
Nunca ejecutar `docker compose down -v` sobre el proyecto principal: elimina el volumen `datos_jenkins`.
El script de CI usa un proyecto aislado (`proyecto-ci`) para evitarlo.
