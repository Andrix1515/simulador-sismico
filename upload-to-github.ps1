# Script PowerShell para subir el proyecto a GitHub automáticamente
# Uso: ./upload-to-github.ps1

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Herramienta de Subida a GitHub - Simulador Sísmico      ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Verificar si Git está instalado
try {
    $gitVersion = git --version
    Write-Host "✓ Git detectado: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git no está instalado. Descárgalo desde: https://git-scm.com/download/win" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "CONFIGURACIÓN INICIAL" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Yellow

# Pedir información al usuario
$gitUser = Read-Host "Tu usuario GitHub (ej: usuario123)"
$gitEmail = Read-Host "Tu email GitHub"
$repoName = Read-Host "Nombre del repositorio (ej: simulador-sismico) [simulador-sismico]"

if ([string]::IsNullOrWhiteSpace($repoName)) {
    $repoName = "simulador-sismico"
}

Write-Host ""
Write-Host "Configurando Git..." -ForegroundColor Cyan

# Configurar Git globalmente
git config --global user.name "$gitUser"
git config --global user.email "$gitEmail"

Write-Host "✓ Usuario configurado: $gitUser" -ForegroundColor Green
Write-Host ""

# Inicializar repositorio
Write-Host "INICIALIZANDO REPOSITORIO LOCAL" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Yellow

if (Test-Path ".git") {
    Write-Host "✓ Repositorio Git ya existe" -ForegroundColor Green
} else {
    Write-Host "Inicializando nuevo repositorio..." -ForegroundColor Cyan
    git init
    Write-Host "✓ Repositorio inicializado" -ForegroundColor Green
}

Write-Host ""
Write-Host "PREPARANDO ARCHIVOS" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Yellow

# Agregar todos los archivos
Write-Host "Agregando archivos..." -ForegroundColor Cyan
git add .
Write-Host "✓ Archivos agregados" -ForegroundColor Green

# Crear commit
Write-Host ""
$commitMsg = Read-Host "Mensaje de commit [Simulador Sísmico SDOF v1.0 - Despliegue inicial]"
if ([string]::IsNullOrWhiteSpace($commitMsg)) {
    $commitMsg = "Simulador Sísmico SDOF v1.0 - Despliegue inicial"
}

git commit -m "$commitMsg"
Write-Host "✓ Cambios comprometidos" -ForegroundColor Green

# Cambiar rama a main
Write-Host ""
Write-Host "Cambiando rama a 'main'..." -ForegroundColor Cyan
git branch -M main
Write-Host "✓ Rama: main" -ForegroundColor Green

Write-Host ""
Write-Host "CONECTAR A GITHUB" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Yellow

Write-Host ""
Write-Host "IMPORTANTE: Necesitas crear el repositorio en GitHub primero" -ForegroundColor Yellow
Write-Host "1. Ve a https://github.com/new" -ForegroundColor Cyan
Write-Host "2. Nombre: $repoName" -ForegroundColor Cyan
Write-Host "3. Público (no inicialices con README)" -ForegroundColor Cyan
Write-Host "4. Copia la URL que te da (HTTPS)" -ForegroundColor Cyan
Write-Host "5. Pégala a continuación" -ForegroundColor Cyan
Write-Host ""

$remoteUrl = Read-Host "URL del repositorio GitHub (https://github.com/usuario/$repoName.git)"

if ([string]::IsNullOrWhiteSpace($remoteUrl)) {
    Write-Host "✗ URL requerida" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Conectando repositorio remoto..." -ForegroundColor Cyan
git remote add origin "$remoteUrl"
Write-Host "✓ Remoto configurado" -ForegroundColor Green

Write-Host ""
Write-Host "SUBIENDO A GITHUB" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Yellow

Write-Host ""
Write-Host "Subiendo archivos (push)..." -ForegroundColor Cyan
Write-Host "⚠️  Si te pide contraseña, usa tu Token Personal (no contraseña)" -ForegroundColor Yellow
Write-Host "   Crea uno en: GitHub → Settings → Developer settings → Tokens" -ForegroundColor Yellow
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║                  ✓ ¡SUBIDA EXITOSA!                        ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    
    Write-Host ""
    Write-Host "Tu repositorio está en: https://github.com/$gitUser/$repoName" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "PRÓXIMOS PASOS:" -ForegroundColor Yellow
    Write-Host "1. Ve a https://vercel.com/sign-up" -ForegroundColor Cyan
    Write-Host "2. Conecta con GitHub" -ForegroundColor Cyan
    Write-Host "3. Selecciona tu repositorio" -ForegroundColor Cyan
    Write-Host "4. ¡Deploy automático en Vercel!" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "O para Streamlit Cloud:" -ForegroundColor Yellow
    Write-Host "1. Ve a https://streamlit.io/cloud" -ForegroundColor Cyan
    Write-Host "2. Conecta con GitHub" -ForegroundColor Cyan
    Write-Host "3. Selecciona tu repositorio" -ForegroundColor Cyan
    Write-Host "4. Archivo: app.py" -ForegroundColor Cyan
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "✗ Error en la subida" -ForegroundColor Red
    Write-Host "Verifica:" -ForegroundColor Yellow
    Write-Host "- URL correcta del repositorio" -ForegroundColor Cyan
    Write-Host "- Token Personal configurado" -ForegroundColor Cyan
    Write-Host "- Conexión a internet activa" -ForegroundColor Cyan
    exit 1
}

Write-Host ""
pause
