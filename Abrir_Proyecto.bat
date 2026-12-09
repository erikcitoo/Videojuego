@echo off
title Lanzador GDevelop - Sincronizacion
cd /d "%~dp0"

:: 1. Evitar sincronizar con GDevelop abierto
tasklist /FI "IMAGENAME eq GDevelop 5.exe" 2>NUL | find /I "GDevelop 5.exe" >NUL
if not errorlevel 1 (
    echo [AVISO] GDevelop 5 ya esta abierto. Cierralo antes de sincronizar.
    pause
    exit /b 1
)

:: 2. Desbloquear automaticamente cualquier fusion atascada anterior
if exist ".git\MERGE_HEAD" (
    echo Limpiando fusion incompleta anterior...
    git merge --abort >nul 2>&1
    git reset --merge >nul 2>&1
)

:: 3. Sacar cualquier .autosave del rastreo de Git sin borrar el archivo local
git rm -f --cached *.autosave >nul 2>&1
if not errorlevel 1 (
    git commit -m "Eliminar autosave del control de Git" >nul 2>&1
)

:: 4. Descargar e integrar cambios aprobados de main
echo Descargando ultimos cambios aprobados desde GitHub...
git fetch origin
git merge origin/main --no-edit

if errorlevel 1 (
    echo.
    echo [ERROR] Hay un conflicto real con main. Revertiendo para no bloquear tu carpeta...
    git merge --abort >nul 2>&1
    echo No abras GDevelop y avisa a Erik.
    pause
    exit /b 1
)

:: 5. Buscar GDevelop 5 (accesos directos del menu Inicio + rutas directas)
set "GD_PATH="
if exist "%APPDATA%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk" (
    set "GD_PATH=%APPDATA%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk"
) else if exist "%ProgramData%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk" (
    set "GD_PATH=%ProgramData%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk"
) else if exist "%LOCALAPPDATA%\Programs\gdevelop\GDevelop 5.exe" (
    set "GD_PATH=%LOCALAPPDATA%\Programs\gdevelop\GDevelop 5.exe"
) else if exist "%LOCALAPPDATA%\Programs\GDevelop 5\GDevelop 5.exe" (
    set "GD_PATH=%LOCALAPPDATA%\Programs\GDevelop 5\GDevelop 5.exe"
) else if exist "%ProgramFiles%\GDevelop 5\GDevelop 5.exe" (
    set "GD_PATH=%ProgramFiles%\GDevelop 5\GDevelop 5.exe"
) else if exist "%ProgramFiles(x86)%\GDevelop 5\GDevelop 5.exe" (
    set "GD_PATH=%ProgramFiles(x86)%\GDevelop 5\GDevelop 5.exe"
)

echo.
if defined GD_PATH (
    echo [OK] Todo sincronizado. Abriendo GDevelop 5...
    start "" "%GD_PATH%" "%~dp0Videojuego.json"
) else (
    echo [OK] Todo sincronizado, pero no se encontro GDevelop 5.
    echo Abre GDevelop 5 manualmente y carga: %~dp0Videojuego.json
    echo [AVISO] Avisa a Erik de esta situación para que te lo solicione. Gracias <3
    pause
)