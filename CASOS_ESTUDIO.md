# 📚 CASOS DE ESTUDIO Y EJEMPLOS

## Introducción

Este documento contiene varios casos de estudio que puedes usar en el simulador para entender el comportamiento dinámico de estructuras SDOF ante cargas sísmicas.

---

## 📋 CASO 1: Edificio Residencial Típico

**Descripción:** Edificio de 5-6 pisos con estructura de concreto armado

### Parámetros
- **Masa:** 1000 kg
- **Rigidez:** 5000 N/m
- **Amortiguamiento:** 1000 N·s/m
- **Amplitud del sismo:** 1.5 m
- **Frecuencia:** 2.0 Hz
- **Duración:** 15 s

### Resultados esperados
- Frecuencia natural: ~1.12 Hz
- Período: ~2.81 s
- Amortiguamiento: ~17.7%
- Desplazamiento máximo: 0.2-0.4 m
- **Conclusión:** Oscilación moderada, buen amortiguamiento

### Interpretación
El edificio experimenta desplazamientos moderados con buena disipación de energía por amortiguamiento. La estructura es segura en este escenario sísmico.

---

## 📋 CASO 2: Estructura Muy Rígida

**Descripción:** Torre de acero con mucha rigidez lateral

### Parámetros
- **Masa:** 2000 kg
- **Rigidez:** 20000 N/m (muy alta)
- **Amortiguamiento:** 2000 N·s/m
- **Amplitud del sismo:** 1.0 m
- **Frecuencia:** 3.0 Hz
- **Duración:** 12 s

### Resultados esperados
- Frecuencia natural: ~3.16 Hz
- Período: ~1.98 s
- Amortiguamiento: ~14.1%
- Desplazamiento máximo: 0.05-0.10 m (muy pequeño)
- **Conclusión:** Muy poca deformación, gran aceleración

### Interpretación
Aunque la estructura se mueve muy poco, experimenta aceleraciones grandes. Esto es importante para elementos no estructurales (muebles, vidrios, equipos).

---

## 📋 CASO 3: Resonancia Estructural (PELIGRO)

**Descripción:** Estructura cuya frecuencia coincide con la del sismo

### Parámetros
- **Masa:** 1000 kg
- **Rigidez:** 3000 N/m
- **Amortiguamiento:** 100 N·s/m (muy bajo)
- **Amplitud del sismo:** 1.5 m
- **Frecuencia:** 1.73 Hz (coincide con frecuencia natural)
- **Duración:** 20 s

### Resultados esperados
- Frecuencia natural: ~1.73 Hz
- Período: ~3.63 s
- Amortiguamiento: 3.2% (crítico bajo)
- Desplazamiento máximo: 0.8-1.2 m (MUY GRANDE)
- **Conclusión:** RESONANCIA - Oscilaciones amplificadas

### Interpretación
⚠️ **SITUACIÓN PELIGROSA**: Cuando la frecuencia del sismo coincide con la natural de la estructura, la amplitud se amplifica enormemente. Esto puede causar colapso estructural.

---

## 📋 CASO 4: Estructura Flexible y Amortiguada

**Descripción:** Puente colgante o estructura flexible

### Parámetros
- **Masa:** 3000 kg (mayor)
- **Rigidez:** 2000 N/m (baja)
- **Amortiguamiento:** 2000 N·s/m (alto)
- **Amplitud del sismo:** 2.0 m
- **Frecuencia:** 1.5 Hz
- **Duración:** 15 s

### Resultados esperados
- Frecuencia natural: ~0.82 Hz
- Período: ~7.69 s
- Amortiguamiento: ~24% (muy bien amortiguado)
- Desplazamiento máximo: 0.4-0.6 m
- **Conclusión:** Oscilaciones grandes pero bien controladas

### Interpretación
Aunque la amplitud de oscilación es considerable, el amortiguamiento alto disipa la energía rápidamente. La estructura se comporta de forma segura. El período largo permite que la estructura "siga" el movimiento del suelo.

---

## 📋 CASO 5: Sin Amortiguamiento (Teórico)

**Descripción:** Sistema ideal sin fricción ni disipación de energía

### Parámetros
- **Masa:** 1000 kg
- **Rigidez:** 4000 N/m
- **Amortiguamiento:** 0 N·s/m (ninguno)
- **Amplitud del sismo:** 1.0 m
- **Frecuencia:** 2.0 Hz
- **Duración:** 20 s

### Resultados esperados
- Frecuencia natural: ~2.0 Hz
- Período: ~3.14 s
- Amortiguamiento: 0% (sin disipación)
- Desplazamiento: Oscilación perpetua
- **Conclusión:** Sistema oscila indefinidamente

### Interpretación
⚠️ **TEÓRICO**: Sin amortiguamiento, la estructura nunca dejaría de oscilar. En la realidad, siempre hay fricción y amortiguamiento que disipan la energía.

---

## 📊 COMPARATIVA DE COMPORTAMIENTOS

| Aspecto | Rígida | Flexible | Resonancia | Amortiguada |
|--------|--------|----------|-----------|-----------|
| Desplazamiento | Muy pequeño | Grande | Muy grande | Moderado |
| Aceleración | Grande | Pequeña | Grande | Pequeña |
| Período | Corto | Largo | Medio | Largo |
| Amortiguamiento | Moderado | Bueno | Malo | Excelente |
| Seguridad | ✓ Buena | ✓ Buena | ✗ Peligrosa | ✓ Excelente |

---

## 🔬 EXPERIMENTOS SUGERIDOS

### Experimento 1: Efecto del Amortiguamiento
1. Establece parámetros base (Caso 1)
2. Reduce amortiguamiento a 100 N·s/m
3. Observa oscilaciones más prolongadas
4. Aumenta a 3000 N·s/m
5. Observa decaimiento rápido

**Conclusión:** Mayor amortiguamiento = menos oscilación

### Experimento 2: Efecto de la Masa
1. Caso base: Masa 1000 kg
2. Cambia a 5000 kg (manteniendo otros parámetros)
3. Observa período más largo
4. Cambia a 500 kg
5. Observa período más corto

**Conclusión:** Más masa = frecuencia más baja

### Experimento 3: Efecto de la Rigidez
1. Caso base: Rigidez 5000 N/m
2. Cambia a 1000 N/m (muy flexible)
3. Observa desplazamientos grandes
4. Cambia a 20000 N/m (muy rígida)
5. Observa desplazamientos muy pequeños

**Conclusión:** Más rigidez = menos desplazamiento

### Experimento 4: Encontrar Resonancia
1. Establece parámetros (Caso 1)
2. Calcula f_n = √(k/m)/(2π)
3. Ajusta la frecuencia de la onda a f_n
4. Observa amplificación de desplazamientos

**Conclusión:** Evitar resonancia en diseño estructural

---

## 📐 FÓRMULAS ÚTILES

### Parámetros Dinámicos
- **Frecuencia Angular**: $\omega_n = \sqrt{k/m}$ [rad/s]
- **Frecuencia Natural**: $f_n = \omega_n / (2\pi)$ [Hz]
- **Período**: $T = 1/f_n = 2\pi/\omega_n$ [s]
- **Amortiguamiento Crítico**: $c_c = 2\sqrt{km}$ [N·s/m]
- **Razón de Amortiguamiento**: $\zeta = c/c_c$

### Clasificación por Amortiguamiento
- **Subamortiguado** (ζ < 1): Oscila alrededor de la posición de equilibrio
- **Críticamente amortiguado** (ζ = 1): No oscila, retorna suavemente al equilibrio
- **Sobreamortiguado** (ζ > 1): Retorno lento al equilibrio, sin oscilación

### Energía
- **Cinética**: $E_c = \frac{1}{2}m\dot{x}^2$ [J]
- **Potencial Elástica**: $E_p = \frac{1}{2}kx^2$ [J]
- **Total Mecánica**: $E_{total} = E_c + E_p$ [J]

---

## 🎯 EJERCICIOS PRÁCTICOS

### Ejercicio 1: Diseño Sísmico
**Objetivo:** Diseñar una estructura que no resuene con un sismo de 2 Hz

1. Abre el simulador
2. Establece frecuencia de onda a 2.0 Hz
3. Ajusta masa y rigidez para que f_n ≠ 2.0 Hz
4. Verifica que no hay amplificación excesiva

### Ejercicio 2: Optimización de Amortiguamiento
**Objetivo:** Encontrar el amortiguamiento que minimiza desplazamiento máximo

1. Frecuencia fija a 2.0 Hz
2. Variía amortiguamiento de 100 a 5000 N·s/m
3. Registra desplazamiento máximo para cada valor
4. Grafica los resultados
5. Encuentra el valor óptimo

### Ejercicio 3: Predicción de Comportamiento
**Objetivo:** Predecir cualitativamente la respuesta sin simular

**Dado:**
- Masa: 2000 kg
- Rigidez: 8000 N/m
- Amortiguamiento: 1500 N·s/m
- Sismo: 1.0 Hz

**Preguntas:**
1. ¿Cuál es la frecuencia natural?
2. ¿Será resonancia? ¿Por qué?
3. ¿Esperarías desplazamientos grandes o pequeños?
4. Simula y verifica tus predicciones

---

## 🏆 CASOS DE ESTUDIO REALES

### Edificio Taipei 101
- Altura: 508 m
- Período: ~7 segundos
- Amortiguador de masa sintonizado (TMD)
- Sobrevivió varios terremotos

### Puente de Tacoma Narrows
- Destruido por oscilación por viento (1940)
- Período ~5 segundos
- Viento resonó con la estructura
- Lecciones: La resonancia es peligrosa

### Estructuras en Japón
- Amortiguadores de amortiguamiento viscoso
- Aisladores sísmicos en base
- Amortiguadores de masa sintonizados (TMD)
- Mejor desempeño sísmico

---

## 📚 REFERENCIAS Y BIBLIOGRAFÍA

1. **Chopra, A. K.** (2012). "Dynamics of Structures"
2. **Clough, R. W., & Penzien, J.** (2003). "Dynamics of Structures"
3. **Paz, M., & Leigh, W.** (2004). "Structural Dynamics: Theory and Computation"

---

**¡Diviértete experimentando con el simulador y aprendiendo dinámica estructural!** 🚀

