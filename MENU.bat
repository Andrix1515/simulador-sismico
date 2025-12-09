@echo off
REM Script de información y navegación del proyecto
REM Muestra las opciones disponibles de forma clara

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
echo      → CASOS_ESTUDIO.md - Ejemplos prácticos
echo.
echo  [4] 📁 Abrir carpeta del proyecto
echo      → Abre en el Explorador de Windows
echo.
echo  [5] ❌ Salir
echo.
echo ┌────────────────────────────────────────────────────────────────┐
echo │  ARCHIVOS INCLUIDOS:                                           │
echo └────────────────────────────────────────────────────────────────┘
echo.
echo  ✓ sismo.html ................... Visualizador web interactivo
echo  ✓ app.py ....................... Aplicación Streamlit
echo  ✓ index.html ................... Centro de control
echo  ✓ ejecutar_streamlit.bat ....... Script automático
echo  ✓ requirements.txt ............. Dependencias Python
echo  ✓ INICIO_RAPIDO.md ............. Guía rápida
echo  ✓ README.md .................... Documentación completa
echo  ✓ CASOS_ESTUDIO.md ............. Ejemplos prácticos
echo.

set /p opcion="Elige una opción (1-5): "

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
    echo  [C] CASOS_ESTUDIO.md - Ejemplos y ejercicios prácticos
    echo  [D] Volver al menú
    echo.
    set /p doc="Elige (A/B/C/D): "
    
    if "%doc%"=="A" start INICIO_RAPIDO.md
    if "%doc%"=="B" start README.md
    if "%doc%"=="C" start CASOS_ESTUDIO.md
    if "%doc%"=="D" goto menu
    
    echo Se abrirá en tu editor de texto...
    pause
    goto menu
)

if "%opcion%"=="4" (
    echo.
    echo Abriendo carpeta del proyecto...
    echo.
    start .
    pause
    goto menu
)

if "%opcion%"=="5" (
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
