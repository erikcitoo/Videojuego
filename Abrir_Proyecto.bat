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

:: 2. Limpiar cualquier fusion o rebase atascado anterior
if exist ".git\MERGE_HEAD" (
    git merge --abort >nul 2>&1
    git reset --merge >nul 2>&1
)
if exist ".git\rebase-merge" git rebase --abort >nul 2>&1
if exist ".git\rebase-apply" git rebase --abort >nul 2>&1

:: 3. Configurar usuario Git local si falta en este PC
git config user.name >nul 2>&1
if errorlevel 1 git config user.name "%USERNAME%"
git config user.email >nul 2>&1
if errorlevel 1 git config user.email "%USERNAME%@videojuego.local"

:: 4. Eliminar cualquier .autosave o .backup de Git en raiz y subcarpetas (sin borrar del PC)
git rm -r -f --cached "*.autosave" "*.backup" >nul 2>&1

:: 5. Guardar cambios locales pendientes para dejar la carpeta limpia antes de mezclar
git add -A >nul 2>&1
git diff --cached --quiet
if errorlevel 1 (
    echo Guardando cambios locales pendientes...
    git commit -m "Autoguardado local antes de sincronizar" >nul 2>&1
)

:: 6. Descargar e integrar novedades de main sin bloquearse por metadatos JSON
echo Descargando ultimos cambios aprobados desde GitHub...
git fetch origin
if errorlevel 1 (
    echo [ERROR] No se pudo conectar con GitHub. Revisa tu internet.
    pause
    exit /b 1
)

git merge origin/main --no-edit >nul 2>&1
if errorlevel 1 (
    git merge --abort >nul 2>&1
    echo Resolviendo diferencias automaticas con main...
    git merge origin/main -X theirs --no-edit >nul 2>&1
    if errorlevel 1 (
        git merge --abort >nul 2>&1
        git reset --merge >nul 2>&1
        echo [ERROR] No se pudo completar la sincronizacion. Avisa a Erik.
        pause
        exit /b 1
    )
)

:: 7. Buscar GDevelop 5 y abrir el proyecto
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
    pause
)
