# 📝 TEST DE NIVEL RÁPIDO

## 🎯 Características del Test

### ¿Qué es?
Un **test de diagnóstico de 9 preguntas** que se muestra automáticamente al abrir la app por primera vez. Determina tu nivel de Python y te lleva directamente al contenido apropiado.

### ¿Cómo funciona?

```
┌─────────────────────────────────────┐
│  🎯 Test de Nivel        [Omitir]   │
├─────────────────────────────────────┤
│  ████████████░░░░░░░░░░░  3/9       │
├─────────────────────────────────────┤
│                                      │
│  ┌──────────────────────────────┐  │
│  │  ¿Qué hace este código?      │  │
│  │  print("Hola")               │  │
│  └──────────────────────────────┘  │
│                                      │
│  ┌──────────────────────────────┐  │
│  │ Muestra "Hola" en pantalla   │  │
│  └──────────────────────────────┘  │
│  ┌──────────────────────────────┐  │
│  │ Guarda "Hola"                │  │
│  └──────────────────────────────┘  │
│  ┌──────────────────────────────┐  │
│  │ Borra "Hola"              ✅  │  │
│  └──────────────────────────────┘  │
│                                      │
│  [    Siguiente Pregunta →    ]     │
└─────────────────────────────────────┘
```

## 📊 Sistema de Evaluación

### Preguntas por Nivel

**🌱 Principiante (3 preguntas)**
- ¿Qué hace print()?
- ¿Cómo se guarda una variable?
- ¿Qué símbolo es para sumar?

**🚀 Intermedio (3 preguntas)**
- ¿Qué imprime un for loop?
- ¿Cómo acceder al primer elemento?
- ¿Qué hace .append()?

**🏆 Avanzado (3 preguntas)**
- ¿Qué son *args?
- ¿Qué es list comprehension?
- ¿Diferencia entre == y is?

### Resultados

| Aciertos | Nivel Asignado | Emoji | XP Bonus |
|----------|---------------|-------|----------|
| 0-3      | Principiante  | 🌱    | +50 XP   |
| 4-6      | Intermedio    | 🚀    | +500 XP  |
| 7-9      | Avanzado      | 🏆    | +1500 XP |

## 🎨 Pantalla de Resultados

```
┌─────────────────────────────────────┐
│                                      │
│             🌱                       │
│                                      │
│     ¡Tu nivel es Principiante!      │
│                                      │
│  ¡Perfecto para empezar!            │
│  Comenzaremos desde lo básico       │
│  de Python.                          │
│                                      │
│  ┌──────────────────────────────┐  │
│  │                               │  │
│  │   3/9            +50          │  │
│  │   Correctas      XP Bono      │  │
│  │                               │  │
│  └──────────────────────────────┘  │
│                                      │
│  [  ¡Empezar a Aprender!  ]         │
│                                      │
└─────────────────────────────────────┘
```

## 💡 Funcionalidades

### ✅ Implementado

1. **Inicio Automático**
   - Se muestra al abrir la app por primera vez
   - Botón "Omitir" siempre visible (asigna nivel Principiante)

2. **Progreso Visual**
   - Barra de progreso animada
   - Contador "3/9"
   - Animaciones de transición

3. **Feedback Inmediato**
   - ✅ Verde para respuestas correctas
   - ❌ Rojo para respuestas incorrectas
   - Muestra respuesta correcta si fallas

4. **Resultados Detallados**
   - Diálogo con gradiente personalizado
   - Nivel asignado con emoji
   - Descripción del nivel
   - Estadísticas: aciertos + XP ganado

5. **Integración con Dashboard**
   - Guarda resultado del test
   - Muestra nivel en tarjeta de bienvenida
   - XP inicial según resultado
   - Botón "Test de Nivel" siempre disponible

6. **Persistencia**
   - Variable `hasCompletedTest` rastrea si hiciste el test
   - Puedes repetirlo cuando quieras desde el Dashboard

## 🎮 Experiencia de Usuario

### Flujo Completo

1. **Usuario abre app** → SplashScreen
2. **Llega al Dashboard** → Test se abre automáticamente
3. **Opciones**:
   - ✅ **Hacer test** → 9 preguntas → Resultado → Dashboard con nivel
   - ⏭️ **Omitir** → Dashboard como Principiante (0 XP)
4. **Dashboard actualizado**:
   - Muestra nivel asignado
   - XP inicial según resultado
   - Botón para repetir test

### Ventajas

✅ **No es obligatorio** - Puedes omitirlo
✅ **Rápido** - Solo 9 preguntas (2-3 minutos)
✅ **Educativo** - Aprendes con el feedback
✅ **Personalizado** - Ve contenido según tu nivel
✅ **Repetible** - Prueba mejorar tu puntuación

## 🚀 Próximas Mejoras

- [ ] **Guardar en local storage** (SharedPreferences)
- [ ] **Banco de 50+ preguntas** aleatorias
- [ ] **Certificado digital** al completar test
- [ ] **Tabla de rankings** de tests
- [ ] **Test por tema** (bucles, funciones, OOP)
- [ ] **Modo cronometrado** para desafío extra
- [ ] **Compartir resultado** en redes sociales

## 📱 Pantallas Creadas

1. **`lib/screens/skill_test_screen.dart`** (510 líneas)
   - Clase `SkillTestScreen` - Widget principal
   - Clase `TestQuestion` - Modelo de pregunta
   - 9 preguntas predefinidas
   - Animaciones y transiciones
   - Diálogo de resultados

2. **Modificaciones en `lib/main.dart`**
   - `DashboardScreen` ahora es StatefulWidget
   - Variables: `hasCompletedTest`, `userLevel`, `totalXP`
   - Método `_showSkillTest()` para abrir test
   - Auto-inicio en `initState()`
   - Botón manual "Test de Nivel" en Dashboard

---

¡El test está listo! 🎉 Ahora la app detecta automáticamente tu nivel de Python.
