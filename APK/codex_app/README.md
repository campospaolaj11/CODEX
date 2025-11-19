# 🐍 CODEX - Aplicación de Aprendizaje de Python

![CODEX Logo](https://img.shields.io/badge/CODEX-Python%20Learning-00C3FF?style=for-the-badge)
![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?style=for-the-badge&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?style=for-the-badge&logo=dart)

## 📱 ¿Qué es CODEX?

**CODEX** es una aplicación móvil estilo **Duolingo** pero para **aprender programación en Python**. 
Diseñada con un sistema de gamificación completo que incluye:

- 🌱 **4 niveles de dificultad**: Principiante, Intermedio, Avanzado y Práctica
- 🎮 **Mini juegos interactivos**: Code Hunter, Speed Coding, Code Puzzle
- ⚡ **Sistema de XP y rachas** para mantener la motivación
- 💙 **Sistema de vidas** (corazones) para hacer el aprendizaje desafiante
- 🏆 **Progreso visual** con barras y checkmarks
- 🔒 **Desbloqueo progresivo** de niveles

## 🚀 Cómo Ejecutar

### Opción 1: Actualizar Flutter (Recomendado)
```bash
flutter upgrade
cd "c:\Users\ASis2\Desktop\01.-MIS PROYECTOS\CODEX\APK\codex_app"
flutter clean
flutter pub get
flutter run
```

### Opción 2: Si el error persiste
```bash
# Reinstalar Flutter completamente
# O ejecutar directamente con Dart VM
dart run
```

## 🎯 Características Implementadas

### ✅ Sistema de Lecciones Completo
- **3 Unidades** en nivel Principiante con 8 lecciones
- **Tipos de preguntas**: Multiple choice, True/False, Code, Fill in the blank, Drag & drop
- **Sistema de puntos**: XP por cada lección completada
- **Feedback inmediato**: Explicaciones en cada respuesta

### ✅ Minijuegos Interactivos
1. 🎯 **Code Hunter** - Encuentra errores en el código
2. ⚡ **Speed Coding** - 5 desafíos rápidos
3. 🧩 **Code Puzzle** - Ordena líneas de código

### ✅ Sistema de Progresión
- **Corazones** (3 vidas por lección)
- **XP dinámico** con animaciones
- **Desbloqueo de niveles** según XP acumulado
- **Progreso guardado** en memoria

## 📂 Estructura del Código

```
lib/
├── main.dart                      # App principal + screens básicas
├── models/
│   └── lesson.dart                # Modelos: Lesson, Question, Level, Unit, UserProgress
├── data/
│   └── lessons_data.dart          # 20+ lecciones con contenido real de Python
└── screens/
    ├── lesson_screen.dart         # UI interactiva para lecciones
    └── lessons_list_screen.dart   # Lista de niveles/unidades/lecciones
```

## 🎮 Flujo de Usuario

1. **Splash Screen** → Pantalla de bienvenida animada
2. **Dashboard** → Resumen de progreso + acciones rápidas
3. **Lista de Lecciones** → 4 niveles organizados por dificultad
4. **Pantalla de Lección** → Contenido teórico + práctica interactiva
5. **Feedback** → Respuesta correcta/incorrecta con explicación
6. **Completado** → Diálogo de éxito con XP ganado

## 📊 Contenido Educativo

### Nivel Principiante (0 XP)
- **Unidad 1**: Introducción a Python (3 lecciones)
- **Unidad 2**: Variables y Tipos de Datos (3 lecciones)
- **Unidad 3**: Control de Flujo (2 lecciones)

### Nivel Intermedio (500 XP)
- **Unidad 4**: Bucles (for, while)
- **Unidad 5**: Listas y operaciones

### Nivel Avanzado (1500 XP)
- **Unidad 6**: Funciones y parámetros

### Zona de Práctica (0 XP - Siempre disponible)
- **Unidad 7**: Minijuegos y desafíos

## 🎨 Diseño UI/UX

- **Tema oscuro** con gradientes (#011826 → #012a3a)
- **Color primario**: #00C3FF (Cyan brillante)
- **Animaciones**: Bounce effect en XP, progress bars
- **Cards con sombras** y bordes redondeados
- **Iconos con contexto**: Emojis para niveles, Material Icons para acciones

## 🐛 Estado Actual

### ✅ Completado
- [x] Modelos de datos completos
- [x] 20+ lecciones con contenido real
- [x] Pantalla interactiva de lecciones
- [x] 6 tipos diferentes de preguntas
- [x] Sistema de XP y corazones
- [x] Animaciones y feedback visual
- [x] Navegación completa
- [x] UI responsive

### ⚠️ Problema Conocido
**Error de versión de Dart snapshot** - Requiere actualizar Flutter o usar comando alternativo

### 🔄 Próximos Pasos
- [ ] Persistencia de datos (SharedPreferences/SQLite)
- [ ] Sonidos y efectos
- [ ] Más lecciones (objetivo: 100+)
- [ ] Sistema de logros
- [ ] Modo oscuro/claro toggle

## 💡 Cómo Agregar Más Lecciones

Edita `lib/data/lessons_data.dart`:

```dart
Lesson(
  id: 'lesson_X_Y',
  title: 'Título de la Lección 🎯',
  description: 'Descripción breve',
  type: LessonType.codeChallenge,
  xp: 25,
  content: '''
Tu contenido explicativo aquí
Con código:
print("Hola Mundo")
''',
  questions: [
    Question(
      question: '¿Tu pregunta?',
      type: QuestionType.multipleChoice,
      options: ['Opción 1', 'Opción 2', 'Opción 3', 'Opción 4'],
      correctAnswer: 'Opción 1',
      explanation: 'Explicación de por qué esta es la respuesta',
    ),
  ],
)
```

---

Made with 💙 by CODEX Team

