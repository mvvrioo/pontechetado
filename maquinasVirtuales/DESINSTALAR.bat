@echo off
setlocal
title Desinstalar PonteChetado
cd /d "%~dp0"
echo.
echo  =====================================================
echo    PonteChetado - Desinstalar todo de Docker
echo    Borra los contenedores, las imagenes, la base de
echo    datos y la contrasena (.env). No borra esta carpeta.
echo  =====================================================
echo.

where docker >nul 2>&1
if errorlevel 1 goto sin_docker
docker info >nul 2>&1
if errorlevel 1 goto docker_apagado

echo  [1/3] Apagando y borrando contenedores, imagenes y base de datos...
docker compose down --volumes --rmi all --remove-orphans
echo.
echo  [2/3] Borrando la cache de compilacion (Flutter, PHP)...
docker builder prune --all --force
echo.
echo  [3/3] Borrando la contrasena de la base de datos (.env)...
if exist ".env" del /q ".env"
echo.
echo  =====================================================
echo    LISTO. PonteChetado quedo desinstalado de Docker.
echo    Para instalarlo de nuevo: doble clic en INSTALAR.bat
echo  =====================================================
echo.
pause
exit /b 0

:sin_docker
echo  ERROR: Docker Desktop no esta instalado.
echo.
pause
exit /b 1

:docker_apagado
echo  ERROR: Docker Desktop no esta abierto. Abrelo, espera a que
echo  diga "Engine running" y vuelve a ejecutar DESINSTALAR.bat
echo.
pause
exit /b 1
