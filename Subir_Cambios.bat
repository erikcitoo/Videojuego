@echo off
title Subir Cambios a GitHub
cd /d "%~dp0"

:: 1. Comprobar que GDevelop esta cerrado
tasklist /FI "IMAGENAME eq GDevelop 5.exe" 2>NUL | find /I "GDevelop 5.exe" >NUL
if not errorlevel 1 (
    echo [ERROR] Tienes GDevelop 5 abierto. Guarda (Ctrl+S), cierralo y vuelve a ejecutar este archivo.
    pause
    exit /b 1
)

:: 2. Evitar subir directamente a main por error
for /f "delims=" %%b in ('git rev-parse --abbrev-ref HEAD') do set "RAMA_ACTUAL=%%b"
if /I "%RAMA_ACTUAL%"=="main" (
    echo [ERROR] Estas en la rama main y no se puede subir directo aqui.
    echo Cambia a tu rama con: git checkout tu-rama
    pause
    exit /b 1
)

:: 3. Limpiar bloqueos y configurar usuario si falta
if exist ".git\MERGE_HEAD" (
    git merge --abort >nul 2>&1
    git reset --merge >nul 2>&1
)
git config user.name >nul 2>&1
if errorlevel 1 git config user.name "%USERNAME%"
git config user.email >nul 2>&1
if errorlevel 1 git config user.email "%USERNAME%@videojuego.local"

:: 4. Eliminar cualquier .autosave o .backup de Git en raiz y subcarpetas
git rm -r -f --cached "*.autosave" "*.backup" >nul 2>&1

:: 5. Guardar cambios locales en la rama del companero
git add -A >nul 2>&1
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "Actualizacion de cambios en GDevelop" >nul 2>&1
)

:: 6. Traer novedades de main antes de subir
git fetch origin
if errorlevel 1 (
    echo [ERROR] No se pudo conectar con GitHub. Revisa tu internet.
    pause
    exit /b 1
)

git merge origin/main --no-edit >nul 2>&1
if errorlevel 1 (
    git merge --abort >nul 2>&1
    git merge origin/main -X ours --no-edit >nul 2>&1
    if errorlevel 1 (
        git merge --abort >nul 2>&1
        git reset --merge >nul 2>&1
        echo [ERROR] Conflicto al mezclar con main. Avisa a Erik.
        pause
        exit /b 1
    )
)

:: 7. Subir cambios a GitHub
echo Subiendo cambios a la rama %RAMA_ACTUAL%...
git push -u origin HEAD
if errorlevel 1 (
    echo [ERROR] No se pudo subir a GitHub. Revisa tu conexion o credenciales.
    pause
    exit /b 1
)

echo.
echo [OK] Cambios subidos correctamente a %RAMA_ACTUAL%.
pause