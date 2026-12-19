@echo off
title Subir Cambios a GitHub
cd /d "%~dp0"

tasklist /FI "IMAGENAME eq GDevelop 5.exe" 2>NUL | find /I "GDevelop 5.exe" >NUL
if not errorlevel 1 goto :err_abierto
tasklist /FI "IMAGENAME eq GDevelop.exe" 2>NUL | find /I "GDevelop.exe" >NUL
if not errorlevel 1 goto :err_abierto

if exist ".git\MERGE_HEAD" git merge --abort >nul 2>&1
if exist ".git\MERGE_HEAD" git reset --merge >nul 2>&1
if exist ".git\rebase-merge" git rebase --abort >nul 2>&1
if exist ".git\rebase-apply" git rebase --abort >nul 2>&1

git config user.name >nul 2>&1
if errorlevel 1 git config user.name "%USERNAME%"
git config user.email >nul 2>&1
if errorlevel 1 git config user.email "%USERNAME%@videojuego.local"

git rm -r -f --cached "*.autosave" "*.backup" >nul 2>&1

for /f "delims=" %%B in ('git rev-parse --abbrev-ref HEAD 2^>NUL') do set "CUR_BRANCH=%%B"
if not defined CUR_BRANCH goto :err_rama

git add -A
git diff --cached --quiet
if not errorlevel 1 goto :preparar_push
echo Guardando tus cambios...
git commit -m "Actualizar cambios desde %CUR_BRANCH%" >nul 2>&1

:preparar_push
echo Sincronizando estado de la rama antes de subir...
git fetch origin --prune
if errorlevel 1 goto :err_red

git show-ref --verify --quiet "refs/remotes/origin/%CUR_BRANCH%"
if errorlevel 1 goto :hacer_push

git merge "origin/%CUR_BRANCH%" -X ours --no-edit >nul 2>&1
if errorlevel 1 git merge --abort >nul 2>&1

:hacer_push
echo Subiendo cambios a GitHub (%CUR_BRANCH%)...
git push -u origin "%CUR_BRANCH%"
if errorlevel 1 goto :err_push

echo.
echo [OK] Cambios subidos correctamente a la rama: %CUR_BRANCH%
if not "%~1"=="--desde-gdevelop" pause
exit /b 0

:err_abierto
echo [AVISO] GDevelop 5 sigue abierto. Guarda (Ctrl+S) y cierralo antes de subir.
pause
exit /b 1

:err_rama
echo [ERROR] No se pudo detectar la rama actual de Git.
pause
exit /b 1

:err_red
echo [ERROR] No se pudo conectar con GitHub. Revisa tu internet.
pause
exit /b 1

:err_push
echo [ERROR] No se pudieron subir los cambios a GitHub. Avisa a Erik.
pause
exit /b 1