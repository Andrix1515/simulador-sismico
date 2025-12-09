# 🚀 GUÍA DE DESPLIEGUE A INTERNET

Tu simulador sísmico está listo para ser publicado en internet. Aquí te muestro varias opciones ordenadas por facilidad:

---

## 🥇 OPCIÓN 1: VERCEL (RECOMENDADO - MÁS FÁCIL)

**Ventajas:**
- ✅ Hosting GRATIS
- ✅ Despliegue automático desde GitHub
- ✅ HTTPS automático
- ✅ Sin configuración compleja
- ✅ Muy rápido
- ✅ Dominio personalizado opcional

**Pasos:**

### 1. Crear repositorio GitHub
```bash
git init
git add .
git commit -m "Initial commit: Simulador Sísmico SDOF v1.0"
git branch -M main
git remote add origin https://github.com/TUUSUARIO/simulador-sismico.git
git push -u origin main
```

### 2. Conectar a Vercel
1. Ve a https://vercel.com
2. Haz clic en "Sign Up" → "Continue with GitHub"
3. Autoriza Vercel
4. Click en "New Project"
5. Selecciona tu repositorio `simulador-sismico`
6. Vercel detectará que es un proyecto estático
7. Click en "Deploy"

### 3. Resultado
- URL: `https://simulador-sismico.vercel.app`
- Actualizaciones automáticas cuando hagas push a GitHub

**Archivos que se despliegan:** `sismo.html`, `index.html` (NO necesitas Python/Streamlit para Vercel)

---

## 🥈 OPCIÓN 2: STREAMLIT CLOUD (PARA ANÁLISIS)

**Ventajas:**
- ✅ Despliegue de app.py directamente
- ✅ Gratis con cuenta GitHub
- ✅ Ideal para análisis científico
- ✅ Gráficas interactivas
- ✅ Actualizaciones en tiempo real

**Pasos:**

### 1. Preparar repositorio GitHub
```bash
# En tu carpeta del proyecto
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/TUUSUARIO/simulador-sismico.git
git push -u origin main
```

### 2. Conectar a Streamlit Cloud
1. Ve a https://streamlit.io/cloud
2. Click en "Deploy an app"
3. Conecta GitHub
4. Selecciona repositorio `simulador-sismico`
5. Rama: `main`
6. Main file path: `app.py`
7. Click "Deploy"

### 3. Resultado
- URL: `https://simulador-sismico.streamlit.app`
- Actualizaciones automáticas

**Archivos necesarios:** `app.py`, `requirements.txt`

---

## 🥉 OPCIÓN 3: GITHUB PAGES (SOLO HTML)

**Ventajas:**
- ✅ 100% GRATIS
- ✅ Hospedaje de GitHub
- ✅ Sin terceros
- ✅ Actualizaciones vía Git
- ✅ Dominio personalizado gratis

**Pasos:**

### 1. Crear repositorio público en GitHub
```bash
# Terminal en tu carpeta
git init
git add .
git commit -m "Simulador Sísmico v1.0"
git remote add origin https://github.com/TUUSUARIO/simulador-sismico.git
git push -u origin main
```

### 2. Habilitar GitHub Pages
1. Ve a GitHub → Settings → Pages
2. Source: Deploy from a branch
3. Branch: main
4. Folder: / (root)
5. Save

### 3. Resultado
- URL: `https://TUUSUARIO.github.io/simulador-sismico/`
- Gratis para siempre
- Tu archivo `sismo.html` estará disponible en la raíz

---

## 🌟 OPCIÓN 4: NETLIFY (ALTERNATIVA A VERCEL)

**Ventajas:**
- ✅ GRATIS como Vercel
- ✅ Interfaz intuitiva
- ✅ Deploy automático
- ✅ Buena documentación en español

**Pasos:**

### 1. Subir a GitHub
```bash
git init
git add .
git commit -m "v1.0"
git remote add origin https://github.com/TUUSUARIO/simulador-sismico.git
git push -u origin main
```

### 2. Conectar a Netlify
1. Ve a https://netlify.com
2. Click "Sign up" → GitHub
3. Autoriza
4. Click "New site from Git"
5. Selecciona repositorio
6. Publish directory: `.` (root)
7. Click "Deploy site"

### 3. Resultado
- URL: `https://simulador-sismico.netlify.app`
- Actualizaciones automáticas desde GitHub

---

## 🎯 OPCIÓN 5: RAILWAY (CON BACKEND PYTHON)

Para ejecutar el app.py con análisis numérico completo:

**Ventajas:**
- ✅ Soporte Python completo
- ✅ Base de datos opcional
- ✅ Versión gratuita decente
- ✅ Fácil de usar

**Pasos:**

### 1. Preparar
```bash
git init
git add .
git commit -m "v1.0"
git remote add origin https://github.com/TUUSUARIO/simulador-sismico.git
git push -u origin main
```

### 2. Desplegar en Railway
1. Ve a https://railway.app
2. Sign up con GitHub
3. New Project → GitHub Repo
4. Selecciona tu repositorio
5. Railway detecta Python automáticamente
6. Configura variables si necesario
7. Deploy

### 3. Resultado
- URL automática generada
- Ejecuta app.py directamente
- Soporte para bases de datos

---

## 📋 COMPARATIVA DE OPCIONES

| Opción | Costo | Facilidad | Velocidad | Ideal Para |
|--------|-------|-----------|-----------|-----------|
| **Vercel** | GRATIS | ⭐⭐⭐ | ⚡⚡⚡ | Visualizador web puro |
| **Streamlit Cloud** | GRATIS | ⭐⭐⭐ | ⚡⚡ | Análisis Streamlit |
| **GitHub Pages** | GRATIS | ⭐⭐⭐⭐ | ⚡⚡⚡ | HTML estático (mejor) |
| **Netlify** | GRATIS | ⭐⭐⭐ | ⚡⚡⚡ | Similar a Vercel |
| **Railway** | GRATIS* | ⭐⭐ | ⚡⚡ | Con backend Python |

*Railway tiene plan gratuito limitado (~$5/mes después)

---

## 🚀 MI RECOMENDACIÓN: COMBO ÓPTIMO

Para máxima flexibilidad, despliega AMBAS opciones:

1. **Visualizador en Vercel** (lo más rápido)
   - URL: `https://simulador-sismico.vercel.app`
   - Archivo: `sismo.html`

2. **Análisis en Streamlit Cloud** (análisis profundo)
   - URL: `https://simulador-sismico.streamlit.app`
   - Archivo: `app.py`

Así tus usuarios pueden elegir entre:
- ✅ Ver la animación rápido (Vercel)
- ✅ Hacer análisis detallado (Streamlit)

---

## 🔧 REQUISITOS PREVIOS

Antes de desplegar, necesitas:

### 1. Cuenta GitHub (GRATIS)
```bash
# Descarga Git desde: https://git-scm.com/download
# Crea cuenta en: https://github.com

# Configura Git localmente
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"
```

### 2. Preparar tu carpeta

Tu carpeta debe tener:
```
simulador-sismico/
├── sismo.html ..................... ✅ Incluido
├── app.py ......................... ✅ Incluido
├── index.html ..................... ✅ Incluido
├── requirements.txt ............... ✅ Incluido
├── .gitignore ..................... ✅ Creado
├── .streamlit/config.toml ......... ✅ Creado
└── README.md ...................... ✅ Incluido
```

---

## 📝 PASO A PASO: GITHUB + VERCEL (OPCIÓN RECOMENDADA)

### Paso 1: Crear repositorio GitHub
1. Ve a https://github.com/new
2. Nombre: `simulador-sismico`
3. Descripción: "Simulador de Respuesta Sísmica SDOF"
4. Público
5. NO inicialices con README (lo haremos nosotros)
6. Create repository

### Paso 2: Subir tu código
```bash
# En PowerShell, en tu carpeta del proyecto
cd "C:\Users\Asus\Desktop\Nueva carpeta (2)\PYTHON"

git init
git add .
git commit -m "Initial commit: Simulador Sísmico SDOF v1.0"
git branch -M main
git remote add origin https://github.com/TUUSUARIO/simulador-sismico.git
git push -u origin main
```

### Paso 3: Desplegar en Vercel
1. Ve a https://vercel.com/sign-up
2. Sign up con GitHub
3. Autoriza Vercel
4. Click "New Project"
5. Selecciona `simulador-sismico`
6. Settings:
   - Framework: Other (Static)
   - Build Command: (dejar vacío)
   - Output Directory: (dejar vacío)
7. Click "Deploy"

### Paso 4: ¡Listo!
- Tu app estará en: `https://simulador-sismico.vercel.app`
- Cada vez que hagas `git push` a GitHub, Vercel se actualiza automáticamente

---

## 📱 DESPUÉS DEL DESPLIEGUE

### Probar tu app
```
https://simulador-sismico.vercel.app/sismo.html
```

### Actualizar el código
```bash
# Haz cambios locales
# Luego:
git add .
git commit -m "Descripción del cambio"
git push

# Vercel se actualiza automáticamente en ~30 segundos
```

### Dominio personalizado
En Vercel → Settings → Domains
Puedes usar un dominio tuyo (ej: simulador.tudominio.com)

---

## 🆘 PROBLEMAS COMUNES

### "Git no está instalado"
→ Descarga desde https://git-scm.com/download/win

### "Error al hacer push"
→ Verifica que creaste el token de GitHub:
   1. GitHub → Settings → Developer settings
   2. Personal access tokens → Tokens (classic)
   3. Generate new token
   4. Scope: repo
   5. Copia el token
   6. Usa como contraseña en Git

### "Vercel dice que no hay index.html"
→ Asegúrate que `index.html` está en la raíz
→ Vercel lo detectará automáticamente

### "Mi app es muy lenta"
→ Vercel es rápido, probablemente sea tu conexión
→ Prueba en otra red

---

## 🎉 PRÓXIMOS PASOS

1. ✅ Prepara tu carpeta (YA ESTÁ LISTA)
2. ⬜ Crea cuenta GitHub
3. ⬜ Crea repositorio
4. ⬜ Sube tu código con Git
5. ⬜ Conecta a Vercel/Streamlit Cloud
6. ⬜ ¡Comparte tu URL!

---

## 📞 RECURSOS ÚTILES

**GitHub:**
- https://docs.github.com/es

**Vercel:**
- https://vercel.com/docs
- https://vercel.com/docs/getting-started-with-vercel

**Streamlit Cloud:**
- https://docs.streamlit.io/streamlit-cloud

**Netlify:**
- https://docs.netlify.com/

---

**¡Tu simulador estará en internet en menos de 10 minutos!** 🚀
