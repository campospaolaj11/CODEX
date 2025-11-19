# 🎮 MINIJUEGOS DE CODEX

## 🎯 1. CODE HUNTER (Caza de Bugs)

### Descripción
Un juego **arcade estilo shooter** donde bugs (códigos con errores) caen desde arriba y debes atraparlos tocándolos antes de que lleguen al suelo.

### Mecánicas
- **Bugs cayendo**: Aparecen códigos Python con errores que caen constantemente
- **Sistema de niveles**: Cada 100 puntos subes de nivel (más rápido, más bugs)
- **Tiempo limitado**: 60 segundos iniciales + bonus por nivel
- **Puntuación**: 10 puntos × nivel por cada bug capturado
- **Efectos visuales**: Explosiones 💥 cuando atrapas un bug

### Ejemplos de Bugs
```python
print(Hola)          → Faltan comillas
if x = 5:            → Debería ser ==
for i in range(10    → Falta cerrar paréntesis
def suma(a b):       → Falta coma entre parámetros
```

### Objetivo
Conseguir la máxima puntuación antes de que se acabe el tiempo. ¡Los bugs perdidos no restan puntos, pero tampoco dan XP!

---

## ⚡ 2. SPEED TYPING (Velocidad de Código)

### Descripción
Un juego de **mecanografía de código** donde debes escribir comandos de Python exactamente como aparecen en pantalla lo más rápido posible.

### Mecánicas
- **Tiempo límite**: 30 segundos
- **Sistema de combo**: Cada acierto consecutivo multiplica puntos (10 + combo × 2)
- **Bonus de tiempo**: +2 segundos por cada comando correcto
- **Feedback visual**: 
  - Fondo verde cuando aciertas ✅
  - Fondo rojo cuando te equivocas ❌
  - Animación de shake al fallar
- **Indicadores visuales**: Puntos de colores muestran progreso letra por letra

### Comandos de Ejemplo
```python
print("Hola")
x = 10
if x > 5:
for i in range(10):
def suma(a, b):
import random
```

### Objetivo
Escribir la máxima cantidad de comandos correctos antes de que se acabe el tiempo. ¡Mantén el combo alto para más puntos!

---

## 🧠 3. MEMORY MATCH (Memoria de Código)

### Descripción
Un juego clásico de **memoria estilo tarjetas** donde debes emparejar comandos de Python con sus emojis representativos.

### Mecánicas
- **Grid 4×4**: 16 tarjetas (8 parejas)
- **Parejas código-emoji**: Cada comando tiene su emoji
- **Sin tiempo límite**: Juega a tu ritmo
- **Contador de movimientos**: Menos movimientos = más puntos
- **Bonus de tiempo**: Puntos extra si terminas rápido (300 - segundos)
- **Puntuación**: 100 - (movimientos × 2) + bonus de tiempo

### Parejas de Ejemplo
```
print()    ↔ 📄
if/else    ↔ 🔀
for        ↔ 🔁
def        ↔ 🛠️
list       ↔ 📋
dict       ↔ 📚
import     ↔ 📦
class      ↔ 🏛️
try        ↔ 🛡️
return     ↔ ↩️
while      ↔ ♾️
True       ↔ ✅
False      ↔ ❌
len()      ↔ 📏
input()    ↔ ⌨️
```

### Objetivo
Encontrar todas las parejas con el menor número de movimientos posible. ¡Memoriza las posiciones!

---

## 🏆 SISTEMA DE PUNTUACIÓN

### Cálculo de XP
Todos los minijuegos dan **XP = Puntuación ÷ 2**

| Minijuego | Puntuación Típica | XP Ganado |
|-----------|-------------------|-----------|
| Code Hunter | 200-500 pts | 100-250 XP |
| Speed Typing | 150-400 pts | 75-200 XP |
| Memory Match | 300-600 pts | 150-300 XP |

### Récords
- **Code Hunter**: ¿Puedes llegar a nivel 5?
- **Speed Typing**: ¿Combo mayor a 10?
- **Memory Match**: ¿Completar en menos de 30 segundos?

---

## 🎨 CARACTERÍSTICAS VISUALES

### Paleta de Colores por Juego

**Code Hunter**
- Fondo: Gradiente morado oscuro (#1a0033 → #330066)
- Bugs: Rojo con brillo neón
- Explosiones: 💥 animadas

**Speed Typing**
- Fondo: Azul oscuro dinámico (cambia con aciertos/errores)
- Texto: Blanco con fuente monoespaciada (Courier)
- Indicadores: Verde (correcto), Rojo (error), Gris (pendiente)

**Memory Match**
- Fondo: Gradiente CODEX (#011826 → #012a3a)
- Tarjetas: Cyan (#00C3FF) cuando ocultas, Blanco cuando visible
- Matches: Verde con animación

### Animaciones
- ✅ **Bounce**: Al ganar puntos
- 🎬 **Shake**: Al fallar
- 🔄 **Flip**: Volteo de tarjetas (Memory Match)
- 📈 **Scale**: Crecimiento de elementos
- 💫 **Explosión**: Partículas al capturar bugs

---

## 🕹️ CONTROLES

| Juego | Control | Acción |
|-------|---------|--------|
| Code Hunter | **Tap** en bugs | Capturar bug |
| Speed Typing | **Teclado** | Escribir código |
| Memory Match | **Tap** en tarjetas | Voltear tarjeta |

---

## 💡 TIPS Y ESTRATEGIAS

### Code Hunter 🎯
- Prioriza bugs cerca del suelo
- No intentes atrapar todos, enfócate en los cercanos
- El nivel sube automáticamente, prepárate para más velocidad

### Speed Typing ⚡
- No mires el teclado, mira la pantalla
- Los errores rompen tu combo, sé preciso
- Practica los comandos más comunes fuera del juego

### Memory Match 🧠
- Memoriza las posiciones desde el inicio
- Busca patrones (esquinas, filas)
- No te apures, no hay límite de tiempo

---

## 🚀 PRÓXIMAS ACTUALIZACIONES

### Nuevos Minijuegos Planeados
- 🏃 **Code Runner**: Plataformas con obstáculos de sintaxis
- 🧩 **Syntax Puzzle**: Rompecabezas de líneas de código
- 🎯 **Bug Sniper**: Modo de precisión con mira
- 🏁 **Code Race**: Carrera contra el tiempo
- 🎪 **Python Circus**: Minijuegos variados estilo WarioWare

### Mejoras Futuras
- [ ] Tabla de líderes global
- [ ] Logros y trofeos por minijuego
- [ ] Modo multijugador
- [ ] Personalización de dificultad
- [ ] Sonidos y música de fondo
- [ ] Vibración háptica
- [ ] Replay de mejores jugadas

---

¡Diviértete aprendiendo Python! 🐍✨
