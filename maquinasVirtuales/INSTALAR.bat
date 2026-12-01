@echo off
setlocal
title Instalar PonteChetado
cd /d "%~dp0"
echo.
echo  =====================================================
echo    PonteChetado - Instalacion completa con Docker
echo    App web + API + base de datos con un solo clic
echo  =====================================================
echo.

rem --- Revisar que el proyecto este descomprimido y completo ---
if not exist "docker-compose.yml" goto falta_proyecto
if not exist "..\src\app\pubspec.yaml" goto falta_proyecto

rem --- Revisar que Docker este instalado ---
echo  Revisando que Docker Desktop este instalado...
where docker >nul 2>&1
if errorlevel 1 goto sin_docker

rem --- Revisar que Docker este encendido ---
echo  Revisando que Docker Desktop este abierto y listo...
docker info >nul 2>&1
if errorlevel 1 goto docker_apagado
echo  Docker esta listo.
echo.

rem --- Contrasena de la base de datos ---
if exist ".env" goto con_env
echo  [1/3] Creando la contrasena de la base de datos (archivo .env)...
set "CLAVE=PonteChetado%RANDOM%%RANDOM%%RANDOM%"
> ".env" echo DB_PASSWORD=%CLAVE%
goto construir
:con_env
echo  [1/3] Ya existe el archivo .env, se usa esa contrasena.

:construir
echo.
echo  [2/3] Descargando y preparando la app, la API y la base de datos.
echo        La PRIMERA vez necesita internet y puede tardar entre 10 y 30 minutos
echo        (descarga Flutter, PHP y MySQL y compila la app).
echo        Vas a ver el avance aqui abajo. NO cierres esta ventana.
echo.
docker compose up -d --build
if errorlevel 1 goto error_compose

echo.
echo  [3/3] Esperando a que la app responda en http://localhost:8081 ...
set /a INTENTOS=0
:esperar
powershell -NoProfile -Command "try { Invoke-WebRequest -UseBasicParsing http://localhost:8081 -TimeoutSec 3 | Out-Null; exit 0 } catch { exit 1 }" >nul 2>&1
if not errorlevel 1 goto listo
set /a INTENTOS+=1
if %INTENTOS% GEQ 60 goto no_responde
timeout /t 3 /nobreak >nul
goto esperar

:listo
echo.
echo  =====================================================
echo    LISTO! PonteChetado esta funcionando
echo  =====================================================
echo    App:  http://localhost:8081
echo    API:  http://localhost:8080/PonteChetado/api
echo.
echo    Cuentas de prueba (contrasena: Chetado2026):
echo      superadmin.demo@pontechetado.test
echo      admin.demo@pontechetado.test
echo      entrenador.demo@pontechetado.test
echo      usuario.demo@pontechetado.test   (socio Premium)
echo      gratis.demo@pontechetado.test    (socio gratis)
echo.
echo    Para apagarlo: APAGAR.bat
echo  =====================================================
start "" http://localhost:8081
pause
exit /b 0

:falta_proyecto
echo  [X] No se encontraron los archivos del proyecto.
echo      Si descargaste el ZIP desde GitHub, primero descomprimelo
echo      (clic derecho, "Extraer todo") y ejecuta INSTALAR.bat desde
echo      la carpeta maquinasVirtuales ya descomprimida.
pause
exit /b 1

:sin_docker
echo  [X] Docker Desktop no esta instalado.
echo      Se abrira la pagina de descarga. Instalalo, abrelo y vuelve a ejecutar este archivo.
start "" https://www.docker.com/products/docker-desktop/
pause
exit /b 1

:docker_apagado
echo  [X] Docker Desktop no esta abierto o todavia esta iniciando.
echo      Abrelo, espera a que abajo diga "Engine running" y vuelve a ejecutar este archivo.
pause
exit /b 1

:error_compose
echo.
echo  [X] No se pudo levantar el proyecto. Revisa los mensajes de arriba.
echo      Si dice que un puerto esta ocupado, cierra XAMPP u otro programa que use
echo      los puertos 8080, 8081 o 3308 y vuelve a ejecutar este archivo.
pause
exit /b 1

:no_responde
echo  [X] La app no respondio a tiempo.
echo      Revisa el estado con: docker compose ps   y   docker compose logs
pause
exit /b 1
