@echo off
REM Menú Principal - Simulador Sísmico SDOF

:inicio
cls
color 0A

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║       🏢  SIMULADOR DE RESPUESTA SÍSMICA SDOF  🏢             ║
echo ║                                                                ║
echo ║        Sistema de Un Grado de Libertad (SDOF)                ║
echo ║        Análisis Dinámico de Estructuras                      ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo ┌────────────────────────────────────────────────────────────────┐
echo │  OPCIONES DISPONIBLES:                                         │
echo └────────────────────────────────────────────────────────────────┘
echo.
echo  [1] 📊 Abrir Visualizador Web (Sin instalación)
echo      → Abre sismo.html en tu navegador
echo      → Animación en tiempo real
echo      → Sin requerimientos
echo.
echo  [2] 🔬 Ejecutar Streamlit (Análisis completo)
echo      → Instala dependencias y ejecuta app.py
echo      → Múltiples gráficas y análisis
echo      → Requiere Python
echo.
echo  [3] 📖 Leer Documentación
echo      → INICIO_RAPIDO.md - Guía de inicio
echo      → README.md - Documentación técnica
echo      → DESPLIEGUE_INTERNET.md - Publicar en línea
echo.
echo  [4] 🚀 Subir a Internet (GitHub + Vercel)
echo      → Guía para publicar tu simulador en línea
echo      → Gratis, sin necesidad de tu PC
echo      → Automático con GitHub
echo.
echo  [5] 📁 Abrir carpeta del proyecto
echo      → Abre en el Explorador de Windows
echo.
echo  [6] ❌ Salir
echo.

set /p opcion="Elige una opción (1-6): "

if "%opcion%"=="1" (
    echo.
    echo Abriendo Visualizador Web...
    echo.
    start sismo.html
    echo Archivo abierto en tu navegador.
    pause
    goto menu
)

if "%opcion%"=="2" (
    echo.
    echo Ejecutando Streamlit...
    echo.
    call ejecutar_streamlit.bat
    goto menu
)

if "%opcion%"=="3" (
    echo.
    echo ┌────────────────────────────────────────────────────────────────┐
    echo │  DOCUMENTACIÓN DISPONIBLE:                                     │
    echo └────────────────────────────────────────────────────────────────┘
    echo.
    echo  [A] INICIO_RAPIDO.md - Cómo empezar (Lee esto primero)
    echo  [B] README.md - Documentación técnica completa
    echo  [C] DESPLIEGUE_INTERNET.md - Guía para publicar en línea
    echo  [D] SUBIR_RAPIDO.txt - Instrucciones rápidas
    echo  [E] CASOS_ESTUDIO.md - Ejemplos y ejercicios prácticos
    echo  [F] Volver al menú
    echo.
    set /p doc="Elige (A/B/C/D/E/F): "
    
    if "%doc%"=="A" start INICIO_RAPIDO.md
    if "%doc%"=="B" start README.md
    if "%doc%"=="C" start DESPLIEGUE_INTERNET.md
    if "%doc%"=="D" start SUBIR_RAPIDO.txt
    if "%doc%"=="E" start CASOS_ESTUDIO.md
    if "%doc%"=="F" goto menu
    
    echo Se abrirá en tu editor de texto...
    pause
    goto menu
)

if "%opcion%"=="4" (
    echo.
    echo ┌────────────────────────────────────────────────────────────────┐
    echo │  OPCIONES PARA SUBIR A INTERNET:                              │
    echo └────────────────────────────────────────────────────────────────┘
    echo.
    echo  [A] Ver guía SUBIR_RAPIDO.txt (Lee primero - muy fácil)
    echo  [B] Ver guía DESPLIEGUE_INTERNET.md (Más detallada)
    echo  [C] Abrir GitHub (para crear repositorio)
    echo  [D] Abrir Vercel (para desplegar)
    echo  [E] Abrir Streamlit Cloud (para análisis)
    echo  [F] Ejecutar script automático (requiere Git)
    echo  [G] Volver al menú
    echo.
    set /p deploy="Elige (A/B/C/D/E/F/G): "
    
    if "%deploy%"=="A" start SUBIR_RAPIDO.txt
    if "%deploy%"=="B" start DESPLIEGUE_INTERNET.md
    if "%deploy%"=="C" start https://github.com/new
    if "%deploy%"=="D" start https://vercel.com/
    if "%deploy%"=="E" start https://streamlit.io/cloud
    if "%deploy%"=="F" (
        echo.
        echo Ejecutando script de subida automática...
        echo.
        powershell -NoProfile -ExecutionPolicy Bypass -File "upload-to-github.ps1"
    )
    if "%deploy%"=="G" goto menu
    
    pause
    goto menu
)

if "%opcion%"=="5" (
    echo.
    echo Abriendo carpeta del proyecto...
    echo.
    start .
    pause
    goto menu
)

if "%opcion%"=="6" (
    echo.
    echo Hasta pronto! 👋
    echo.
    exit /b 0
)

echo.
echo ✗ Opción no válida. Intenta de nuevo.
echo.
pause
goto menu

:menu
cls
goto inicio
