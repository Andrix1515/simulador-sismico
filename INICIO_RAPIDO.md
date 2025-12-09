# 🎯 GUÍA DE INICIO RÁPIDO

## 🚀 OPCIÓN 1: Visualizador Web (Más Fácil - Sin Instalación)

### Paso 1: Abre el archivo
1. Ve a la carpeta: `C:\Users\Asus\Desktop\Nueva carpeta (2)\PYTHON`
2. Haz doble clic en **`index.html`** o **`sismo.html`**
3. Se abrirá en tu navegador (Chrome, Firefox, Edge, etc.)

### Paso 2: Usa los controles
- Desliza los controles para cambiar parámetros
- Haz clic en **▶️ Reproducir** para iniciar la simulación
- Observa cómo se mueven los tres edificios

✅ **¡Listo!** No requiere instalación de nada.

---

## 🔬 OPCIÓN 2: Streamlit (Análisis Completo)

### Prerequisitos
- Necesitas tener **Python** instalado
- Si no lo tienes, descárgalo desde: https://www.python.org/downloads/

### Paso 1: Instalación (Primer uso)

**Opción A - Automática (Más Fácil):**
1. Ve a la carpeta del proyecto
2. Haz doble clic en **`ejecutar_streamlit.bat`**
3. Espera a que instale las librerías
4. Se abrirá automáticamente en tu navegador

**Opción B - Manual:**

Abre una terminal (PowerShell o CMD) y ejecuta:

```powershell
cd "C:\Users\Asus\Desktop\Nueva carpeta (2)\PYTHON"
pip install -r requirements.txt
```

### Paso 2: Ejecutar la aplicación

**Opción A - Con el script (Recomendado):**
```
Doble clic en: ejecutar_streamlit.bat
```

**Opción B - Desde terminal:**
```powershell
cd "C:\Users\Asus\Desktop\Nueva carpeta (2)\PYTHON"
streamlit run app.py
```

### Paso 3: Usa la aplicación

1. Se abrirá en `http://localhost:8501`
2. Ajusta los controles en el panel izquierdo
3. Observa las gráficas en tiempo real
4. Analiza los datos numéricos

✅ **Ventajas:**
- Múltiples gráficas (6+)
- Análisis de energía
- Estadísticas detalladas
- Cálculos de precisión RK45

---

## 📁 Archivos Principales

| Archivo | Descripción | Cómo Usar |
|---------|-------------|----------|
| **index.html** | Centro de control con enlaces | Abre en navegador |
| **sismo.html** | Visualizador web con animación | Doble clic para abrir |
| **app.py** | Aplicación Streamlit completa | `streamlit run app.py` |
| **ejecutar_streamlit.bat** | Script automático de inicio | Doble clic para ejecutar |
| **requirements.txt** | Dependencias Python | `pip install -r requirements.txt` |
| **README.md** | Documentación técnica completa | Abre con editor de texto |

---

## ⚙️ CONTROLES DISPONIBLES

### En el Visualizador Web

**Panel Izquierdo:**
- Masa (500-5000 kg)
- Rigidez (1000-10000 N/m)
- Amortiguamiento (0-5000 N·s/m)
- Amplitud de onda (0.1-3.0 m)
- Frecuencia (0.5-5.0 Hz)
- Duración (5-30 segundos)

**Botones:**
- ▶️ **Reproducir** - Inicia la simulación
- ↻ **Reiniciar** - Vuelve al inicio
- **Línea de Tiempo** - Haz clic para ir a un tiempo específico

### En Streamlit

Usa los deslizadores en el panel izquierdo para ajustar todos los parámetros.
Las gráficas se actualizan automáticamente en tiempo real.

---

## 🎓 EJEMPLOS DE USO

### Ejemplo 1: Estructura Flexible
- Masa: 3000 kg
- Rigidez: 2000 N/m
- Amortiguamiento: 1500 N·s/m
- **Resultado:** Oscilaciones grandes, largo período

### Ejemplo 2: Estructura Rígida
- Masa: 1000 kg
- Rigidez: 9000 N/m
- Amortiguamiento: 3000 N·s/m
- **Resultado:** Oscilaciones pequeñas, período corto

### Ejemplo 3: Sin Amortiguamiento
- Masa: 1000 kg
- Rigidez: 5000 N/m
- Amortiguamiento: 0 N·s/m
- **Resultado:** Oscilaciones perpetuas (resonancia)

---

## 🐛 SOLUCIÓN DE PROBLEMAS

### "Python no está instalado"
→ Descarga e instala Python desde https://www.python.org/downloads/
→ Durante la instalación, marca "Add Python to PATH"

### "ModuleNotFoundError: No module named 'streamlit'"
→ Ejecuta: `pip install -r requirements.txt`

### "El navegador no abre el HTML"
→ Haz clic derecho en el archivo HTML
→ Selecciona "Abrir con" → Elige tu navegador (Chrome, Firefox, Edge)

### "Streamlit se abre pero dice 'ERROR'"
→ Verifica que Python está actualizado: `python --version`
→ Intenta reinstalar: `pip install --upgrade streamlit`

### "La simulación es muy lenta"
→ Reduce la duración (5-10 segundos)
→ Cierra otras aplicaciones pesadas

---

## 💡 CONSEJOS

✓ Usa el **Visualizador Web** para demostraciones rápidas  
✓ Usa **Streamlit** para análisis científico detallado  
✓ Guarda los gráficos: Haz clic derecho en una gráfica en Streamlit  
✓ Experimenta cambiando un parámetro a la vez  
✓ Lee el README.md para comprendre mejor las ecuaciones matemáticas

---

## 📊 PARÁMETROS IMPORTANTES

**Frecuencia Natural:** ω_n = √(k/m)  
**Período:** T = 2π/ω_n  
**Amortiguamiento Crítico:** c_c = 2√(mk)  
**Razón de Amortiguamiento:** ζ = c/c_c

---

## 🆘 NECESITAS AYUDA?

1. **Lee el README.md** - Tiene toda la documentación técnica
2. **Prueba los ejemplos** - En la sección "Ejemplos de Uso"
3. **Intenta con valores diferentes** - Experimenta y observa cambios
4. **Consulta la tabla comparativa** - En index.html

---

**¡Disfruta simulando! 🚀**

Cualquier pregunta, consulta la documentación técnica en README.md
