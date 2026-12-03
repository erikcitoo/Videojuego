@echo off
title Lanzador GDevelop - Sincronizando ultimos cambios...
tasklist /FI "IMAGENAME eq GDevelop 5.exe" 2>NUL | find /I /N "GDevelop 5.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo [AVISO] GDevelop ya esta abierto. Cierralo antes de actualizar para no perder cambios.
    pause
    exit /b
)
echo Descargando ultimos cambios aprobados desde GitHub...
git fetch origin
git pull origin main
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Hubo un problema al sincronizar con GitHub. No abras GDevelop y avisa a Erik.
    pause
    exit /b
)
echo Abriendo proyecto en GDevelop...
start "" "%LOCALAPPDATA%\Programs\gdevelop\GDevelop 5.exe" "%~dp0Videojuego.json"