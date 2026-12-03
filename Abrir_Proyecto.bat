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
git pull --no-edit origin main
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Hubo un problema al sincronizar con GitHub. No abras GDevelop y avisa a Erik.
    pause
    exit /b
)

echo Buscando GDevelop 5 en este equipo...
set "GD_PATH="

if exist "%APPDATA%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk" (
    set "GD_PATH=%APPDATA%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk"
) else if exist "%ProgramData%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk" (
    set "GD_PATH=%ProgramData%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk"
) else if exist "%LOCALAPPDATA%\Programs\gdevelop\GDevelop 5.exe" (
    set "GD_PATH=%LOCALAPPDATA%\Programs\gdevelop\GDevelop 5.exe"
) else if exist "%ProgramFiles%\GDevelop 5\GDevelop 5.exe" (
    set "GD_PATH=%ProgramFiles%\GDevelop 5\GDevelop 5.exe"
)

if defined GD_PATH (
    echo Abriendo proyecto en GDevelop...
    start "" "%GD_PATH%" "%~dp0Videojuego.json"
) else (
    echo [AVISO] Ya se han descargado los ultimos cambios, pero GDevelop no esta en las rutas habituales.
    echo Abre GDevelop manualmente y selecciona el archivo Videojuego.json de esta carpeta.
    pause
)
