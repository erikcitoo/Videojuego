@echo off
cd /d "%~dp0"

echo ==========================================
echo   SUBIR CAMBIOS A GITHUB
echo ==========================================
echo.

REM 1. Comprobar que GDevelop 5 esta cerrado
tasklist /FI "IMAGENAME eq GDevelop 5.exe" 2>NUL | find /I /N "GDevelop 5.exe">NUL
if "%ERRORLEVEL%"=="0" goto :err_gdevelop

REM 2. Evitar subir directamente a main
set RAMA_ACTUAL=
for /f "delims=" %%i in ('git rev-parse --abbrev-ref HEAD 2^>NUL') do set RAMA_ACTUAL=%%i
if "%RAMA_ACTUAL%"=="" goto :err_git
if "%RAMA_ACTUAL%"=="main" goto :err_main

REM 3. Limpiar bloqueos anteriores
if exist ".git\MERGE_HEAD" git merge --abort >NUL 2>&1
if exist ".git\MERGE_HEAD" git reset --merge >NUL 2>&1

REM 4. Configurar usuario Git local si falta
git config user.name >NUL 2>&1 || git config user.name "%USERNAME%"
git config user.email >NUL 2>&1 || git config user.email "%USERNAME%@videojuego.local"

REM 5. Sacar archivos .autosave y .backup del rastreo de Git
git rm -r -f --cached "*.autosave" "*.backup" >NUL 2>&1

REM 6. Detectar cambios locales y pedir descripcion
git add -A >NUL 2>&1
git diff --cached --quiet
if "%ERRORLEVEL%"=="0" goto :sin_cambios_nuevos

echo Archivos modificados o anadidos:
git status -s
echo.
set "DESC="
set /p "DESC=Escribe brevemente que has hecho: "
if not defined DESC set "DESC=Actualizacion de cambios en GDevelop"
set "DESC=%DESC:"='%"

git commit -m "%DESC%"
if not "%ERRORLEVEL%"=="0" goto :err_commit
goto :sincronizar

:sin_cambios_nuevos
set PENDIENTES=0
for /f "delims=" %%c in ('git rev-list --count origin/%RAMA_ACTUAL%..HEAD 2^>NUL') do set PENDIENTES=%%c
if not "%PENDIENTES%"=="0" goto :sincronizar
echo [AVISO] No se han detectado cambios nuevos para subir.
echo Si editaste algo en GDevelop, abre el proyecto, pulsa Ctrl+S y cierra GDevelop antes de subir.
goto :fin

:sincronizar
echo.
echo Descargando novedades de main...
git fetch origin
if not "%ERRORLEVEL%"=="0" goto :err_red

git merge origin/main --no-edit >NUL 2>&1
if "%ERRORLEVEL%"=="0" goto :subir

git merge --abort >NUL 2>&1
git merge origin/main -X ours --no-edit >NUL 2>&1
if not "%ERRORLEVEL%"=="0" goto :err_conflicto

:subir
echo Subiendo cambios a la rama %RAMA_ACTUAL%...
git push -u origin HEAD
if not "%ERRORLEVEL%"=="0" goto :err_push

echo.
echo [OK] Cambios subidos correctamente a %RAMA_ACTUAL%.
goto :fin

:err_gdevelop
echo [ERROR] Tienes GDevelop 5 abierto. Guarda con Ctrl+S, cierralo y vuelve a ejecutar este archivo.
goto :fin

:err_git
echo [ERROR] No se detecto el repositorio Git en esta carpeta.
goto :fin

:err_main
echo [ERROR] Estas en la rama main y no se puede subir directo aqui.
echo Cambia a tu rama con: git checkout tu-rama
goto :fin

:err_commit
echo [ERROR] No se pudo guardar el commit local.
goto :fin

:err_red
echo [ERROR] No se pudo conectar con GitHub. Revisa tu conexion a internet.
goto :fin

:err_conflicto
git merge --abort >NUL 2>&1
git reset --merge >NUL 2>&1
echo [ERROR] Conflicto al mezclar con main. Revisa con git status.
goto :fin

:err_push
echo [ERROR] No se pudo subir a GitHub. Revisa tu sesion o permisos.
goto :fin

:fin
echo.
pause