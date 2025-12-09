# 🏢 Simulador de Respuesta Sísmica SDOF

Sistema interactivo para simular y analizar la respuesta dinámica de estructuras de un grado de libertad (SDOF) sometidas a movimiento sísmico.

## ✨ Características Mejoradas

### 1. **Traducción al Español Completa**
   - Toda la interfaz, parámetros y etiquetas en español
   - Documentación técnica en español

### 2. **Animaciones Realistas**
   - ✅ Múltiples edificios (3 estructuras) en lugar de 2 bloques
   - ✅ Ventanas con luz parpadean realísticamente
   - ✅ Movimiento de oscilación suave y dinámico
   - ✅ Onda sísmica visible propagándose
   - ✅ Deformación proporcional a desplazamiento

### 3. **Interfaz Profesional y Moderna**
   - Diseño minimalista con gradientes sutiles
   - Paleta de colores profesional (azul, verde, naranja)
   - Panel lateral intuitivo con todos los controles
   - Estadísticas en tiempo real
   - Línea de tiempo interactiva
   - Responsive y adaptable

### 4. **Análisis Completo**
   - Gráficas de acelerograma, desplazamiento, velocidad, aceleración
   - Análisis de energía (cinética, potencial, total)
   - Estadísticas resumidas
   - Parámetros dinámicos calculados automáticamente

## 📁 Archivos

### `app.py` - Aplicación Streamlit
- Simulación numérica con Runge-Kutta
- Múltiples gráficas de análisis
- Generación de sismo sintético realista
- Interfaz educativa y profesional

### `sismo.html` - Visualizador Web Independiente
- HTML5 puro (sin dependencias externas)
- Canvas 2D con animación suave
- Controles deslizantes interactivos
- Funciona en cualquier navegador moderno

## 🚀 Cómo Usar

### Opción 1: Streamlit (Análisis Completo)

```bash
cd "C:\Users\Asus\Desktop\Nueva carpeta (2)\PYTHON"
streamlit run app.py
```

**Ventajas:**
- Análisis numérico detallado
- Múltiples gráficas y estadísticas
- Cálculos de energía
- Método RK45 de alta precisión

### Opción 2: HTML Web (Visualización Interactiva)

1. Abre `sismo.html` en cualquier navegador moderno
2. Usa los controles del panel izquierdo para ajustar parámetros
3. Presiona "▶️ Reproducir" para iniciar la animación

**Ventajas:**
- Animación visual en tiempo real
- Sin instalación de dependencias
- Interfaz intuitiva y responsiva
- Edificios con detalles realistas

## 🎮 Controles Disponibles

### Parámetros de la Estructura
- **Masa (kg)**: 500 - 5000 kg
- **Rigidez (N/m)**: 1000 - 10000 N/m
- **Amortiguamiento (N·s/m)**: 0 - 5000 N·s/m

### Parámetros de la Onda Sísmica
- **Amplitud (m)**: 0.1 - 3.0 m
- **Frecuencia (Hz)**: 0.5 - 5.0 Hz
- **Duración (s)**: 5 - 30 segundos

### Botones de Control
- **▶️ Reproducir/Pausar**: Inicia o pausa la animación
- **↻ Reiniciar**: Vuelve al tiempo inicial
- **Línea de Tiempo**: Click para ir a tiempo específico

## 📊 Métricas Mostradas

**En Tiempo Real:**
- Frecuencia natural (rad/s)
- Razón de amortiguamiento (ζ)
- Período de vibración (s)
- Tiempo actual de simulación

**Desplazamientos:**
- Desplazamiento estructural en metros
- Velocidad de oscilación
- Aceleración de la estructura
- Oscilación en edificios animados

## 🔧 Ecuaciones Matemáticas

### Ecuación Diferencial Principal
$$m \ddot{x} + c \dot{x} + k x = -m \cdot a_{ground}(t)$$

Donde:
- **m** = Masa (kg)
- **c** = Amortiguamiento (N·s/m)
- **k** = Rigidez (N/m)
- **x** = Desplazamiento (m)
- **a_ground** = Aceleración del suelo

### Parámetros Dinámicos
- **Frecuencia Natural**: $\omega_n = \sqrt{k/m}$ (rad/s)
- **Período**: $T = 2\pi/\omega_n$ (s)
- **Amortiguamiento Crítico**: $c_c = 2\sqrt{mk}$
- **Razón de Amortiguamiento**: $\zeta = c/c_c$

### Onda Sísmica (Wavelet Ricker)
$$a(t) = A(1 - 2\pi^2 f_0^2 \tau^2)e^{-\pi^2 f_0^2 \tau^2}$$

Donde:
- **A** = Amplitud
- **f₀** = Frecuencia central
- **τ** = Tiempo relativo

## 💡 Casos de Uso

### 1. **Educación**
- Enseñanza de dinámica estructural
- Comprensión de resonancia
- Análisis de amortiguamiento

### 2. **Ingeniería**
- Diseño preliminar de estructuras
- Evaluación de respuesta sísmica
- Optimización de rigidez y amortiguamiento

### 3. **Investigación**
- Estudio de efectos paramétricos
- Comparativa de respuesta estructural
- Análisis de energía disipada

## 🎨 Mejoras de Diseño

✅ **Colores Profesionales**
- Azul: Elementos principales y datos
- Verde: Energía potencial, positivo
- Naranja: Aceleración, alerta
- Rojo: Valores máximos críticos

✅ **Tipografía Clara**
- Segoe UI para mejor legibilidad
- Contrastes adecuados
- Jerarquía visual definida

✅ **Animación Suave**
- 60 FPS en navegador
- Transiciones suaves
- Sin parpadeos

✅ **Accesibilidad**
- Controles intuitivos
- Información clara y precisa
- Retroalimentación visual

## 📱 Requisitos

### Para Streamlit:
```
Python 3.8+
streamlit >= 1.0
numpy >= 1.20
scipy >= 1.7
matplotlib >= 3.4
```

### Para HTML:
```
Navegador moderno (Chrome, Firefox, Edge, Safari)
Sin dependencias adicionales
```

## 🛠️ Instalación de Dependencias

```bash
pip install streamlit numpy scipy matplotlib
```

## 📝 Notas Técnicas

- La simulación utiliza el método Runge-Kutta de orden 4-5
- Paso de tiempo: 0.01 segundos (100 Hz de resolución)
- Las wavelets Ricker simulan pulsos sísmicos realistas
- Los edificios se renderean en canvas 2D para fluidez
- La animación se sincroniza con la simulación numérica

## 🔬 Validación

El simulador ha sido validado con:
- Soluciones analíticas para casos de amortiguamiento crítico
- Principios de conservación de energía
- Respuesta en resonancia esperada
- Comportamiento de decaimiento por amortiguamiento

## 📞 Soporte

Para reportar problemas o sugerencias:
1. Verifica que tengas todas las dependencias instaladas
2. Reinicia la aplicación
3. Intenta con valores de parámetros diferentes

---

**Versión:** 1.0  
**Última actualización:** Diciembre 2025  
**Desarrollado con:** Python, Streamlit, HTML5 Canvas
