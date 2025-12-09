@echo off
REM Script para subir a GitHub automáticamente
REM Ejecuta el script PowerShell

setlocal enabledelayedexpansion

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║   SUBIR PROYECTO A GITHUB Y VERCEL/STREAMLIT             ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

REM Verificar si PowerShell está disponible
where powershell >nul 2>&1
if errorlevel 1 (
    echo ERROR: PowerShell no está instalado
    pause
    exit /b 1
)

REM Ejecutar el script PowerShell
echo Iniciando script de subida...
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "upload-to-github.ps1"

if errorlevel 1 (
    echo.
    echo ✗ Error en la ejecución
    pause
    exit /b 1
) else (
    echo.
    echo ✓ Proceso completado
    pause
    exit /b 0
)
