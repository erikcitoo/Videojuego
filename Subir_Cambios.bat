@echo off
title Subir Cambios a GitHub
cd /d "%~dp0"

:: 1. Comprobar que GDevelop esta cerrado para asegurar que guardo todo en disco
tasklist /FI "IMAGENAME eq GDevelop 5.exe" 2>NUL | find /I "GDevelop 5.exe" >NUL
if not errorlevel 1 (
    echo [ERROR] Tienes GDevelop 5 abierto. Guarda (Ctrl+S), cierralo y vuelve a ejecutar este archivo.
    pause
    exit /b 1
)

:: 2. Limpiar bloqueos o .autosave rastreados
if exist ".git\MERGE_HEAD" (
    git merge --abort >nul 2>&1
    git reset --merge >nul 2>&1
)
git rm -f --cached *.autosave >nul 2>&1

:: 3. Guardar cambios locales en la rama actual
git add .
git commit -m "Actualizacion de cambios en GDevelop"

:: 4. Traer novedades de main antes de subir
git fetch origin
git merge origin/main --no-edit
if errorlevel 1 (
    git merge --abort >nul 2>&1
    echo [ERROR] Conflicto al mezclar con main. Tu trabajo local esta a salvo, avisa a Erik por privado.
    pause
    exit /b 1
)

:: 5. Subir a la rama activa del companero
git push -u origin HEAD
if errorlevel 1 (
    echo [ERROR] No se pudo subir a GitHub. Revisa tu conexion o credenciales. Ejecuta otra vez, si ves que vuelve a fallar, avisa a Erik por privado.
    pause
    exit /b 1
)

echo.
echo [OK] Cambios subidos correctamente a GitHub. Erik lo comprobará pronto...
pause