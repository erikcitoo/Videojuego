@echo off
title Lanzador GDevelop - Sincronizacion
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

git add -A >nul 2>&1
git diff --cached --quiet
if not errorlevel 1 goto :sincronizar
echo Guardando cambios locales pendientes...
git commit -m "Autoguardado local antes de sincronizar" >nul 2>&1

:sincronizar
echo Descargando ultimos cambios desde GitHub...
git fetch origin --prune
if errorlevel 1 goto :err_red

for /f "delims=" %%B in ('git rev-parse --abbrev-ref HEAD 2^>NUL') do set "CUR_BRANCH=%%B"
if not defined CUR_BRANCH goto :merge_main
if "%CUR_BRANCH%"=="main" goto :merge_main

git show-ref --verify --quiet "refs/remotes/origin/%CUR_BRANCH%"
if errorlevel 1 goto :merge_main
git merge "origin/%CUR_BRANCH%" -X theirs --no-edit >nul 2>&1
if errorlevel 1 git merge --abort >nul 2>&1

:merge_main
git merge origin/main --no-edit >nul 2>&1
if not errorlevel 1 goto :buscar_gd

git merge --abort >nul 2>&1
echo Resolviendo diferencias automaticas con main...
git merge origin/main -X theirs --no-edit >nul 2>&1
if not errorlevel 1 goto :buscar_gd

:: Si hubo conflicto de archivo borrado/modificado, quedarse con la version de main
for /f "delims=" %%F in ('git diff --name-only --diff-filter=U 2^>NUL') do git checkout origin/main -- "%%F" >nul 2>&1
git add -A >nul 2>&1
git commit -m "Sincronizar con main" --no-edit >nul 2>&1
if errorlevel 1 goto :err_conflicto

:buscar_gd
set "GD_PATH="
if exist "%LOCALAPPDATA%\Programs\gdevelop\GDevelop 5.exe" set "GD_PATH=%LOCALAPPDATA%\Programs\gdevelop\GDevelop 5.exe"
if not defined GD_PATH if exist "%LOCALAPPDATA%\Programs\gdevelop\GDevelop.exe" set "GD_PATH=%LOCALAPPDATA%\Programs\gdevelop\GDevelop.exe"
if not defined GD_PATH if exist "%LOCALAPPDATA%\Programs\GDevelop 5\GDevelop 5.exe" set "GD_PATH=%LOCALAPPDATA%\Programs\GDevelop 5\GDevelop 5.exe"
if not defined GD_PATH if exist "%LOCALAPPDATA%\Programs\GDevelop 5\GDevelop.exe" set "GD_PATH=%LOCALAPPDATA%\Programs\GDevelop 5\GDevelop.exe"
if not defined GD_PATH if exist "%ProgramFiles%\GDevelop 5\GDevelop 5.exe" set "GD_PATH=%ProgramFiles%\GDevelop 5\GDevelop 5.exe"
if not defined GD_PATH if exist "%ProgramFiles%\GDevelop 5\GDevelop.exe" set "GD_PATH=%ProgramFiles%\GDevelop 5\GDevelop.exe"
if not defined GD_PATH if exist "%ProgramFiles(x86)%\GDevelop 5\GDevelop 5.exe" set "GD_PATH=%ProgramFiles(x86)%\GDevelop 5\GDevelop 5.exe"
if not defined GD_PATH if exist "%ProgramFiles(x86)%\GDevelop 5\GDevelop.exe" set "GD_PATH=%ProgramFiles(x86)%\GDevelop 5\GDevelop.exe"

if not defined GD_PATH for /f "delims=" %%F in ('dir /b /s "%LOCALAPPDATA%\Programs\GDevelop*.exe" "%USERPROFILE%\Desktop\GDevelop*.exe" "%USERPROFILE%\Downloads\GDevelop*.exe" 2^>NUL') do if not defined GD_PATH set "GD_PATH=%%F"

if not defined GD_PATH if exist "%APPDATA%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk" set "GD_PATH=%APPDATA%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk"
if not defined GD_PATH if exist "%ProgramData%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk" set "GD_PATH=%ProgramData%\Microsoft\Windows\Start Menu\Programs\GDevelop 5.lnk"

echo.
if defined GD_PATH goto :abrir_gd
echo [OK] Todo sincronizado, pero no se encontro GDevelop 5 en este PC.
echo Abre GDevelop manualmente y carga: %~dp0Videojuego.json
pause
exit /b 0

:abrir_gd
echo [OK] Todo sincronizado. Abriendo GDevelop 5...
start "" "%GD_PATH%" "%~dp0Videojuego.json"
exit /b 0

:err_abierto
echo [AVISO] GDevelop 5 ya esta abierto. Cierralo antes de sincronizar.
pause
exit /b 1

:err_red
echo [ERROR] No se pudo conectar con GitHub. Revisa tu internet.
pause
exit /b 1

:err_conflicto
git merge --abort >nul 2>&1
git reset --merge >nul 2>&1
echo [ERROR] No se pudo completar la sincronizacion. Avisa a Erik.
pause
exit /b 1