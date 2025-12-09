# ==========================================================
# SIMULADOR INTERACTIVO DE RESPUESTA SÍSMICA SDOF
# Hecho con Streamlit
# Sistema de Un Grado de Libertad
# ==========================================================

import streamlit as st
import numpy as np
from scipy.integrate import solve_ivp
import matplotlib
# For headless environments (Streamlit Cloud / servidores), usar backend 'Agg'
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
import matplotlib.patches as mpatches

# Configuración de página
st.set_page_config(
    page_title="Simulador Sísmico SDOF",
    page_icon="🏢",
    layout="wide",
    initial_sidebar_state="expanded"
)

# Estilos personalizados
st.markdown("""
    <style>
    .main {
        padding-top: 2rem;
    }
    .metric-card {
        background-color: #f0f2f6;
        padding: 20px;
        border-radius: 10px;
        margin-bottom: 10px;
    }
    </style>
    """, unsafe_allow_html=True)

# ===========================================
# Función Ricker para simular pulsos sísmicos
# ===========================================
def ricker(t, t0, f0):
    """Wavelet Ricker para simular pulsos sísmicos realistas"""
    tau = t - t0
    a = (np.pi * f0 * tau)**2
    return (1 - 2*a) * np.exp(-a)

# =============================
# Encabezado profesional
# =============================
col1, col2 = st.columns([2, 1])
with col1:
    st.title("🏢 Simulador de Respuesta Sísmica SDOF")
    st.markdown("**Sistema de Un Grado de Libertad - Análisis Dinámico de Estructuras**")
with col2:
    st.markdown("""
    <div style='text-align: right;'>
    <small>v1.0 - 2025</small>
    </div>
    """, unsafe_allow_html=True)

# =============================
# Panel de controles (sidebar)
# =============================
with st.sidebar:
    st.header("⚙️ Parámetros del Sistema")
    
    st.subheader("Estructura")
    m = st.slider("Masa (kg)", 0.1, 10.0, 1.0, 0.1, 
                  help="Masa de la estructura en kilogramos")
    c = st.slider("Amortiguamiento (N·s/m)", 0.0, 5.0, 0.5, 0.1,
                  help="Coeficiente de amortiguamiento viscoso")
    k = st.slider("Rigidez (N/m)", 1.0, 100.0, 20.0, 1.0,
                  help="Rigidez lateral de la estructura")
    
    st.divider()
    
    st.subheader("Onda Sísmica")
    T = st.slider("Duración (s)", 5, 60, 20, 5,
                  help="Duración total de la simulación")
    intensidad = st.slider("Intensidad del sismo", 0.1, 3.0, 1.0, 0.1,
                          help="Factor de amplitud de la onda")
    
    col1, col2 = st.columns(2)
    with col1:
        st.metric("Frecuencia Natural (Hz)", f"{np.sqrt(k/m)/(2*np.pi):.2f}")
    with col2:
        st.metric("Período (s)", f"{2*np.pi/np.sqrt(k/m):.2f}")

# =============================
# Generar sismo sintético realista
# =============================
dt = 0.01
t = np.arange(0, T, dt)

# Superposición de wavelets Ricker para simular movimiento sísmico complejo
acc = (
    0.8 * ricker(t, T/3 - 5, 1.0)
    + 1.2 * ricker(t, T/3, 2.5)
    + 0.6 * ricker(t, T/3 + 5, 4.0)
    + 0.3 * ricker(t, T/2, 1.2)
    + 0.4 * ricker(t, 2*T/3, 3.0)
)

# Envolvente de amplitud (más realista)
env = np.exp(-((t - T/2) / (T/4)) ** 2)
acc *= env

# Agregar ruido sísmico de fondo
np.random.seed(0)
acc += 0.05 * np.random.randn(len(t))

# Normalizar y escalar
acc = acc / max(abs(acc)) * (0.6 * intensidad)

F_t = m * acc

# =============================
# Resolver la ecuación del SDOF
# =============================
def modelo_sdof(ti, y):
    """Ecuación diferencial: m·ẍ + c·ẋ + k·x = F(t)"""
    x, v = y
    Fi = np.interp(ti, t, F_t)
    a = (Fi - c * v - k * x) / m
    return [v, a]
try:
    y0 = [0, 0]
    # Evitar dense_output en entornos con restricciones; RK45 sin dense_output es suficiente
    sol = solve_ivp(modelo_sdof, [0, T], y0, t_eval=t, method='RK45')
    x = sol.y[0]
    v = sol.y[1]
except Exception as e:
    st.error(f"Error al resolver la ecuación diferencial: {e}")
    # Valores de respaldo para evitar que la app falle completamente
    x = np.zeros_like(t)
    v = np.zeros_like(t)

# Calcular aceleración de la estructura
a_struct = np.gradient(v, dt)

# Calcular energías
E_cinetica = 0.5 * m * v**2
E_potencial = 0.5 * k * x**2
E_total = E_cinetica + E_potencial

# =============================
# Mostrar resultados
# =============================

# Fila 1: Gráficas principales
col1, col2 = st.columns(2)

# Acelerograma del sismo
with col1:
    st.subheader("📊 Acelerograma del Sismo")
    fig1, ax1 = plt.subplots(figsize=(10, 4))
    ax1.plot(t, acc, color='#FF6B6B', linewidth=1.5, label='Aceleración del suelo')
    ax1.fill_between(t, acc, alpha=0.3, color='#FF6B6B')
    ax1.set_xlabel("Tiempo (s)", fontsize=11)
    ax1.set_ylabel("Aceleración (m/s²)", fontsize=11)
    ax1.grid(True, alpha=0.3)
    ax1.legend()
    plt.tight_layout()
    st.pyplot(fig1)

# Respuesta del SDOF - Desplazamiento
with col2:
    st.subheader("📈 Desplazamiento de la Estructura")
    fig2, ax2 = plt.subplots(figsize=(10, 4))
    ax2.plot(t, x, color='#4ECDC4', linewidth=2, label='Desplazamiento')
    ax2.fill_between(t, x, alpha=0.2, color='#4ECDC4')
    ax2.set_xlabel("Tiempo (s)", fontsize=11)
    ax2.set_ylabel("Desplazamiento (m)", fontsize=11)
    ax2.grid(True, alpha=0.3)
    ax2.legend()
    plt.tight_layout()
    st.pyplot(fig2)

# Fila 2: Velocidad y Aceleración
col1, col2 = st.columns(2)

with col1:
    st.subheader("🔄 Velocidad de la Estructura")
    fig3, ax3 = plt.subplots(figsize=(10, 4))
    ax3.plot(t, v, color='#95E1D3', linewidth=1.5)
    ax3.fill_between(t, v, alpha=0.2, color='#95E1D3')
    ax3.set_xlabel("Tiempo (s)", fontsize=11)
    ax3.set_ylabel("Velocidad (m/s)", fontsize=11)
    ax3.grid(True, alpha=0.3)
    plt.tight_layout()
    st.pyplot(fig3)

with col2:
    st.subheader("⚡ Aceleración de la Estructura")
    fig4, ax4 = plt.subplots(figsize=(10, 4))
    ax4.plot(t, a_struct, color='#F38181', linewidth=1.5)
    ax4.fill_between(t, a_struct, alpha=0.2, color='#F38181')
    ax4.set_xlabel("Tiempo (s)", fontsize=11)
    ax4.set_ylabel("Aceleración (m/s²)", fontsize=11)
    ax4.grid(True, alpha=0.3)
    plt.tight_layout()
    st.pyplot(fig4)

# Fila 3: Análisis de energía y comparativa
col1, col2 = st.columns(2)

with col1:
    st.subheader("⚡ Evolución de Energía")
    fig5, ax5 = plt.subplots(figsize=(10, 4))
    ax5.plot(t, E_cinetica, label='Energía Cinética', linewidth=2, color='#3498db')
    ax5.plot(t, E_potencial, label='Energía Potencial', linewidth=2, color='#2ecc71')
    ax5.plot(t, E_total, label='Energía Total', linewidth=2.5, color='#e74c3c', linestyle='--')
    ax5.set_xlabel("Tiempo (s)", fontsize=11)
    ax5.set_ylabel("Energía (J)", fontsize=11)
    ax5.legend(loc='best')
    ax5.grid(True, alpha=0.3)
    plt.tight_layout()
    st.pyplot(fig5)

with col2:
    st.subheader("📊 Comparativa: Entrada vs Salida")
    fig6, ax6 = plt.subplots(figsize=(10, 4))
    
    # Normalizar para comparación
    acc_norm = acc / np.max(np.abs(acc))
    x_norm = x / np.max(np.abs(x))
    
    ax6.plot(t, acc_norm, label='Aceleración del suelo (norm)', linewidth=1.5, alpha=0.7)
    ax6.plot(t, x_norm, label='Desplazamiento estructura (norm)', linewidth=2)
    ax6.set_xlabel("Tiempo (s)", fontsize=11)
    ax6.set_ylabel("Amplitud Normalizada", fontsize=11)
    ax6.legend(loc='best')
    ax6.grid(True, alpha=0.3)
    plt.tight_layout()
    st.pyplot(fig6)

# =============================
# Estadísticas y resumen
# =============================
st.divider()
st.subheader("📋 Resumen de Resultados")

col1, col2, col3, col4 = st.columns(4)

with col1:
    st.metric(
        "Desplazamiento Máximo",
        f"{np.max(np.abs(x)):.4f} m",
        f"±{np.max(np.abs(x)):.4f} m"
    )

with col2:
    st.metric(
        "Velocidad Máxima",
        f"{np.max(np.abs(v)):.4f} m/s",
        f"±{np.max(np.abs(v)):.4f} m/s"
    )

with col3:
    st.metric(
        "Aceleración Máxima",
        f"{np.max(np.abs(a_struct)):.4f} m/s²",
        f"±{np.max(np.abs(a_struct)):.4f} m/s²"
    )

with col4:
    st.metric(
        "Energía Total Máxima",
        f"{np.max(E_total):.4f} J"
    )

# =============================
# Información adicional
# =============================
st.divider()

with st.expander("ℹ️ Información Técnica"):
    st.markdown("""
    ### Ecuación Diferencial
    $$m \\ddot{x} + c \\dot{x} + k x = F(t)$$
    
    Donde:
    - **m**: Masa de la estructura (kg)
    - **c**: Amortiguamiento viscoso (N·s/m)
    - **k**: Rigidez lateral (N/m)
    - **x**: Desplazamiento relativo (m)
    - **F(t)**: Fuerza sísmica = -m·a_ground(t)
    
    ### Parámetros Dinámicos Calculados
    - **Frecuencia Natural**: ω_n = √(k/m) rad/s
    - **Período Natural**: T = 2π/ω_n s
    - **Amortiguamiento Crítico**: c_c = 2√(mk)
    - **Razón de Amortiguamiento**: ζ = c/c_c
    
    ### Método de Integración
    Se utiliza el método de Runge-Kutta de orden 4-5 (RK45) para resolver 
    numéricamente la ecuación diferencial con alta precisión.
    """)

st.markdown("---")
st.caption("🔬 Simulador educativo de dinámica estructural | Análisis de respuesta sísmica SDOF")
