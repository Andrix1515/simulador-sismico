@echo off
REM Script para instalar dependencias y ejecutar la aplicación Streamlit
REM Este archivo instalará las librerías necesarias y ejecutará app.py

echo.
echo ========================================
echo Simulador Sísmico SDOF - Streamlit
echo ========================================
echo.

REM Verificar si Python está instalado
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python no está instalado o no está en el PATH.
    echo Por favor instala Python desde https://www.python.org/
    pause
    exit /b 1
)

echo.
echo [1/3] Actualizando pip...
python -m pip install --upgrade pip

echo.
echo [2/3] Instalando dependencias...
pip install -r requirements.txt

if errorlevel 1 (
    echo.
    echo ERROR al instalar las dependencias.
    echo Verifica tu conexión a internet.
    pause
    exit /b 1
)

echo.
echo [3/3] Iniciando Streamlit...
echo.
echo La aplicación se abrirá en tu navegador.
echo Para detener la aplicación, presiona Ctrl+C en esta ventana.
echo.

streamlit run app.py

pause
