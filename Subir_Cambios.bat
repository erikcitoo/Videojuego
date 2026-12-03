@echo off
title Subir cambios a GitHub
cd /d "%~dp0"

if "%~1"=="--desde-gdevelop" (
    echo [IMPORTANTE] Asegurate de haber pulsado Ctrl+S en GDevelop antes de continuar.
    echo.
) else (
    tasklist /FI "IMAGENAME eq GDevelop 5.exe" 2>NUL | find /I /N "GDevelop 5.exe">NUL
    if "%ERRORLEVEL%"=="0" (
        echo [AVISO] GDevelop sigue abierto. Guardalo con Ctrl+S y cierralo antes de subir cambios.
        pause
        exit /b
    )
)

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

git add .
git commit -m "%MSG%"
git push -u origin "%RAMA%"

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] No se pudieron subir los cambios. Revisa tu conexion o avisa a Erik.
) else (
    echo [OK] Cambios subidos a %RAMA%. Ahora abre la Pull Request en GitHub.
)
pause