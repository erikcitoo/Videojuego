@echo off
title Lanzador GDevelop - Sincronizacion con GitHub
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
    echo No abras GDevelop y avisa a Erik por privado.
    pause
    exit /b 1
)

echo.
echo [OK] Todo sincronizado. Abriendo GDevelop...
start "" "Videojuego.json"