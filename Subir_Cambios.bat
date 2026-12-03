@echo off
title Subir cambios a GitHub
cd /d "%~dp0"

if "%~1"=="--desde-gdevelop" goto saltar_comprobacion

tasklist /FI "IMAGENAME eq GDevelop 5.exe" 2>NUL | find /I "GDevelop 5.exe" >NUL
if errorlevel 1 goto saltar_comprobacion

echo [AVISO] GDevelop 5 sigue abierto (o quedo un proceso en segundo plano).
echo Guarda tu trabajo en GDevelop y cierralo antes de subir cambios.
pause
exit /b

:saltar_comprobacion
for /f "tokens=*" %%i in ('git branch --show-current') do set RAMA=%%i
if "%RAMA%"=="main" (
    echo [ERROR] Estas en la rama main. No se puede subir directo aqui. Avisa a Erik.
    pause
    exit /b
)

echo Rama actual: %RAMA%
git status -s
echo.
set /p MSG="Escribe brevemente que has hecho (o pulsa Enter): "
if "%MSG%"=="" set MSG=Actualizacion en %RAMA%

git add -A
git commit -m "%MSG%"
git push -u origin "%RAMA%"

if errorlevel 1 (
    echo [ERROR] No se pudieron subir los cambios. Revisa tu conexion o avisa a Erik.
) else (
    echo [OK] Cambios subidos a %RAMA%. La Pull Request se creara automaticamente en GitHub.
)
pause