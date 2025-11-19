import '../models/lesson.dart';

class LessonsData {
  static List<Level> getAllLevels() {
    return [
      getBeginnerLevel(),
      getIntermediateLevel(),
      getAdvancedLevel(),
      getPracticeLevel(),
    ];
  }

  // NIVEL PRINCIPIANTE
  static Level getBeginnerLevel() {
    return Level(
      id: 'beginner',
      name: 'Principiante',
      description: '¡Comienza tu aventura en Python!',
      difficulty: LevelDifficulty.beginner,
      requiredXP: 0,
      icon: '🌱',
      units: [
        // UNIDAD 1: Introducción
        Unit(
          id: 'unit1',
          title: 'Primeros Pasos',
          orderIndex: 0,
          totalXP: 150,
          lessons: [
            // Lección 1: ¿Qué es Python?
            Lesson(
              id: 'lesson_1_1',
              title: 'Conoce a Python 🐍',
              description: 'Tu primer amigo en programación',
              type: LessonType.theory,
              xp: 10,
              content: '''
🤔 ¿Qué es programar?
Es darle instrucciones a la computadora, como una receta de cocina.

🐍 Python es como un traductor
Tú escribes en Python (fácil de leer) y la computadora lo entiende.

💡 ¿Para qué sirve?
• Instagram está hecho con Python
• YouTube usa Python
• Netflix usa Python
• ¡Hasta la NASA usa Python!

🎯 ¿Por qué Python?
Es como aprender inglés: fácil de empezar y muy útil.

¡Vamos a crear tu primer programa!
''',
              questions: [
                Question(
                  question: 'Programar es como darle una receta a la computadora',
                  type: QuestionType.trueFalse,
                  options: ['Verdadero', 'Falso'],
                  correctAnswer: 'Verdadero',
                  explanation: '¡Exacto! Le das pasos a seguir, como en una receta de cocina.',
                ),
                Question(
                  question: '¿Cuál de estas apps usa Python?',
                  type: QuestionType.multipleChoice,
                  options: ['Instagram', 'Ninguna', 'Solo juegos', 'No sé'],
                  correctAnswer: 'Instagram',
                  explanation: '¡Sí! Instagram, YouTube y muchas apps famosas usan Python.',
                ),
              ],
            ),

            // Lección 2: Mi primer print
            Lesson(
              id: 'lesson_1_2',
              title: '¡Hola Mundo! 👋',
              description: 'Tu primera orden a la computadora',
              type: LessonType.codeChallenge,
              xp: 20,
              content: '''
🗣️ Tu primera palabra mágica: print()

Imagina que tienes un megáfono 📢
print() es ese megáfono para la computadora.

📝 Ejemplo:
print("Hola")
↓
La computadora dice: Hola

🎯 Reglas simples:
1. Escribe: print()
2. Dentro de los paréntesis: "tu mensaje"
3. ¡Usa comillas! → "así"

💡 Piensa en print como GRITAR
Todo lo que pongas entre "comillas", la computadora lo mostrará.

Ejemplos:
print("Me llamo Ana")  → Muestra: Me llamo Ana
print("Tengo 15 años") → Muestra: Tengo 15 años
print("🎮 Me gustan los juegos") → Muestra: 🎮 Me gustan los juegos
''',
              questions: [
                Question(
                  question: 'Completa para que la computadora diga: Hola',
                  type: QuestionType.fillInTheBlank,
                  options: ['print', 'escribe', 'di', 'muestra'],
                  correctAnswer: 'print',
                  explanation: '¡Perfecto! print() es la palabra mágica para mostrar cosas.',
                ),
                Question(
                  question: 'Escribe el código completo para mostrar: Mi nombre',
                  type: QuestionType.code,
                  options: [],
                  correctAnswer: 'print("Mi nombre")',
                  explanation: '¡Genial! Recuerda: print("lo que quieres mostrar")',
                  codeTemplate: '___("Mi nombre")',
                ),
                Question(
                  question: '¿Qué hace este código?\nprint("Pizza 🍕")',
                  type: QuestionType.multipleChoice,
                  options: ['Muestra: Pizza 🍕', 'Borra la pantalla', 'Da un error', 'No hace nada'],
                  correctAnswer: 'Muestra: Pizza 🍕',
                  explanation: 'Exacto! print() muestra todo lo que está entre comillas.',
                ),
                Question(
                  question: 'Las comillas "" son necesarias en print()',
                  type: QuestionType.trueFalse,
                  options: ['Verdadero', 'Falso'],
                  correctAnswer: 'Verdadero',
                  explanation: '¡Correcto! Sin comillas, Python no sabe que es texto.',
                ),
              ],
            ),

            // Lección 3: Emojis y Texto
            Lesson(
              id: 'lesson_1_3',
              title: 'Mensajes Creativos 🎨',
              description: 'Haz que tus mensajes sean únicos',
              type: LessonType.practice,
              xp: 15,
              content: '''
🎨 ¡Python entiende emojis!

Puedes hacer mensajes divertidos:
print("Hola 👋")
print("Estoy feliz 😊")
print("Pizza 🍕 es vida")

📝 Varios mensajes = Varias líneas
print("Línea 1")
print("Línea 2")
print("Línea 3")

💡 Cada print() hace un mensaje nuevo

Resultado:
Línea 1
Línea 2
Línea 3

🎯 Practica: Haz una presentación de 3 líneas
print("Hola, soy Ana")
print("Tengo 15 años")
print("Me gusta Python 🐍")
''',
              questions: [
                Question(
                  question: 'Escribe un mensaje con tu emoji favorito',
                  type: QuestionType.code,
                  options: [],
                  correctAnswer: 'print("',
                  explanation: '¡Genial! Puedes usar cualquier emoji en Python.',
                  codeTemplate: 'print("Me gusta ___")',
                ),
                Question(
                  question: '¿Cuántas líneas muestra este código?\nprint("A")\nprint("B")',
                  type: QuestionType.multipleChoice,
                  options: ['2 líneas', '1 línea', '0 líneas', 'Error'],
                  correctAnswer: '2 líneas',
                  explanation: 'Cada print() es una línea nueva. A y B se ven separados.',
                ),
                Question(
                  question: 'Los emojis 😊 funcionan dentro de print()',
                  type: QuestionType.trueFalse,
                  options: ['Verdadero', 'Falso'],
                  correctAnswer: 'Verdadero',
                  explanation: '¡Sí! Python es moderno y entiende emojis perfectamente.',
                ),
              ],
            ),
          ],
        ),

        // UNIDAD 2: Variables
        Unit(
          id: 'unit2',
          title: 'Variables Mágicas',
          orderIndex: 1,
          totalXP: 200,
          lessons: [
            Lesson(
              id: 'lesson_2_1',
              title: 'Cajas Mágicas 📦',
              description: 'Guarda cosas para usarlas después',
              type: LessonType.theory,
              xp: 15,
              content: '''
🤔 ¿Qué es una variable?
Es como una CAJA con un nombre donde guardas algo.

📦 Ejemplo del mundo real:
Imagina una caja con la etiqueta "dulces" 🍬
Dentro guardas: 5 dulces

En Python:
dulces = 5

📝 Cómo funciona:
1. Nombre de la caja → dulces
2. Símbolo de guardar → =
3. Lo que guardas → 5

💡 MÁS EJEMPLOS:

nombre = "María"
↑        ↑
caja    contenido

edad = 14
↑      ↑
caja   contenido

videojuego = "Minecraft"
↑              ↑
caja       contenido

🎯 REGLAS:
• El nombre NO lleva comillas
• El texto SÍ lleva comillas ""
• Los números NO llevan comillas

✅ Correcto:
nombre = "Ana"  (texto con comillas)
puntos = 100    (número sin comillas)

❌ Incorrecto:
"nombre" = Ana  (nombre con comillas)
puntos = "100"  (número con comillas)
''',
              questions: [
                Question(
                  question: 'Una variable es como una caja donde guardas cosas',
                  type: QuestionType.trueFalse,
                  options: ['Verdadero', 'Falso'],
                  correctAnswer: 'Verdadero',
                  explanation: '¡Exacto! Es como una caja con etiqueta donde guardas información.',
                ),
                Question(
                  question: 'Crea una variable "edad" con el número 10',
                  type: QuestionType.code,
                  options: [],
                  correctAnswer: 'edad = 10',
                  explanation: '¡Perfecto! Los números van sin comillas.',
                  codeTemplate: 'edad ___ 10',
                ),
                Question(
                  question: '¿Cuál está CORRECTO?',
                  type: QuestionType.multipleChoice,
                  options: ['nombre = "Pedro"', '"nombre" = Pedro', 'nombre = Pedro', 'nombre Pedro'],
                  correctAnswer: 'nombre = "Pedro"',
                  explanation: 'Perfecto! nombre sin comillas, Pedro con comillas porque es texto.',
                ),
                Question(
                  question: 'Ordena el código correcto:',
                  type: QuestionType.dragAndDrop,
                  options: ['color', '=', '"rojo"'],
                  correctAnswer: 'color = "rojo"',
                  explanation: '¡Bien! Variable = Valor (texto entre comillas)',
                ),
              ],
            ),

            Lesson(
              id: 'lesson_2_2',
              title: 'Usando tus Cajas 🎁',
              description: 'Saca lo que guardaste',
              type: LessonType.practice,
              xp: 20,
              content: '''
💡 ¿Para qué guardar si no lo usas?

Cuando guardas algo en una variable, puedes usarlo después:

🎯 EJEMPLO 1: Nombre
nombre = "Carlos"
print(nombre)

Resultado: Carlos

📝 ¿Qué pasó?
1. Guardamos "Carlos" en la caja "nombre"
2. Le dijimos a print: "muestra lo que hay en nombre"
3. Print abre la caja y muestra: Carlos

🎯 EJEMPLO 2: Puntos en videojuego
puntos = 50
print(puntos)
print(puntos)

Resultado:
50
50

💭 ¡Puedes usar la misma caja muchas veces!

🎯 EJEMPLO 3: Combinar con print
edad = 15
print("Tengo")
print(edad)
print("años")

Resultado:
Tengo
15
años

🌟 VENTAJA: Si cambias la edad, todo se actualiza:
edad = 16
print("Tengo")
print(edad)
print("años")

Ahora muestra: Tengo 16 años
''',
              questions: [
                Question(
                  question: '¿Qué muestra este código?\nmascota = "Perro"\nprint(mascota)',
                  type: QuestionType.multipleChoice,
                  options: ['Perro', 'mascota', 'Error', 'Nada'],
                  correctAnswer: 'Perro',
                  explanation: '¡Correcto! print(mascota) muestra lo que guardaste en mascota.',
                ),
                Question(
                  question: 'Completa: fruta = "Manzana"\nprint(___)',
                  type: QuestionType.fillInTheBlank,
                  options: ['fruta', '"fruta"', 'Manzana', '"Manzana"'],
                  correctAnswer: 'fruta',
                  explanation: 'Para mostrar la variable, escribe su nombre SIN comillas.',
                ),
                Question(
                  question: 'Crea una variable "juego" con "Minecraft" y muéstrala',
                  type: QuestionType.code,
                  options: [],
                  correctAnswer: 'juego = "Minecraft"\nprint(juego)',
                  explanation: '¡Genial! Primero guardas, luego muestras con print.',
                  codeTemplate: 'juego = "Minecraft"\nprint(___)',
                ),
                Question(
                  question: 'Puedo usar una variable varias veces',
                  type: QuestionType.trueFalse,
                  options: ['Verdadero', 'Falso'],
                  correctAnswer: 'Verdadero',
                  explanation: '¡Sí! Una vez guardado, puedes usarlo cuantas veces quieras.',
                ),
              ],
            ),

            Lesson(
              id: 'lesson_2_3',
              title: 'Números y Matemáticas 🔢',
              description: 'Python puede calcular',
              type: LessonType.codeChallenge,
              xp: 25,
              content: '''
🧮 Python es una CALCULADORA súper potente

➕ SUMA
print(5 + 3)  →  Resultado: 8
print(10 + 20)  →  Resultado: 30

➖ RESTA  
print(10 - 4)  →  Resultado: 6
print(50 - 25)  →  Resultado: 25

✖️ MULTIPLICACIÓN (usa *)
print(5 * 3)  →  Resultado: 15
print(2 * 10)  →  Resultado: 20

➗ DIVISIÓN (usa /)
print(10 / 2)  →  Resultado: 5.0
print(20 / 4)  →  Resultado: 5.0

💡 COMBINA con variables:
manzanas = 5
naranjas = 3
total = manzanas + naranjas
print(total)  →  8

🎯 EJEMPLO REAL: Tienda
precio = 100
descuento = 20
precio_final = precio - descuento
print(precio_final)  →  80

🌟 Python calcula TODO automáticamente
''',
              questions: [
                Question(
                  question: '¿Qué muestra print(7 + 3)?',
                  type: QuestionType.multipleChoice,
                  options: ['10', '73', '7 + 3', 'Error'],
                  correctAnswer: '10',
                  explanation: '¡Correcto! Python calcula 7 + 3 = 10',
                ),
                Question(
                  question: 'Calcula: print(20 - 5)',
                  type: QuestionType.fillInTheBlank,
                  options: ['15', '25', '20', '5'],
                  correctAnswer: '15',
                  explanation: 'Perfecto! 20 menos 5 es 15',
                ),
                Question(
                  question: 'Escribe código que sume 8 + 2',
                  type: QuestionType.code,
                  options: [],
                  correctAnswer: 'print(8 + 2)',
                  explanation: '¡Excelente! Python hace la suma por ti.',
                  codeTemplate: 'print(8 ___ 2)',
                ),
                Question(
                  question: 'Ordena: monedas = 10 + 5',
                  type: QuestionType.dragAndDrop,
                  options: ['monedas', '=', '10 + 5'],
                  correctAnswer: 'monedas = 10 + 5',
                  explanation: '¡Bien! Guardas el resultado de la suma en la variable.',
                ),
              ],
            ),
          ],
        ),

        // UNIDAD 3: Control de Flujo
        Unit(
          id: 'unit3',
          title: 'Decisiones',
          orderIndex: 2,
          totalXP: 250,
          lessons: [
            Lesson(
              id: 'lesson_3_1',
              title: 'Preguntas y Respuestas 🤔',
              description: 'Enseña a Python a decidir',
              type: LessonType.theory,
              xp: 20,
              content: '''
🧠 ¿Qué son las decisiones?

En la vida real:
SI hace frío ENTONCES uso abrigo
SI tengo hambre ENTONCES como

En Python es igual:

🎯 La palabra mágica: if
if significa "SI" en inglés

📝 ESTRUCTURA:
if condición:
    haz esto

⚠️ IMPORTANTE: Las 4 espacios (sangría)
Todo lo que va después de if DEBE tener espacios

🌟 EJEMPLO SIMPLE:
edad = 10

if edad < 12:
    print("Eres un niño")

¿Qué pasa aquí?
1. Python pregunta: ¿edad es menor que 12?
2. Respuesta: Sí (10 es menor que 12)
3. Entonces: Muestra "Eres un niño"

🎮 EJEMPLO VIDEOJUEGO:
puntos = 150

if puntos > 100:
    print("¡Nivel superado!")

¿Qué pasa?
1. ¿Puntos es mayor que 100?
2. Sí (150 > 100)
3. Muestra: ¡Nivel superado!

🔍 SÍMBOLOS DE COMPARACIÓN:
> mayor que
< menor que  
>= mayor o igual que
<= menor o igual que
== es igual a (dos iguales!)
!= es diferente de

💡 RECUERDA:
= → guardar (edad = 10)
== → comparar (edad == 10)
''',
              questions: [
                Question(
                  question: 'if significa "SI" en español',
                  type: QuestionType.trueFalse,
                  options: ['Verdadero', 'Falso'],
                  correctAnswer: 'Verdadero',
                  explanation: '¡Correcto! if es como decir "SI pasa esto, entonces haz..."',
                ),
                Question(
                  question: '¿Qué símbolo significa "mayor que"?',
                  type: QuestionType.multipleChoice,
                  options: ['>', '<', '=', '=='],
                  correctAnswer: '>',
                  explanation: 'Perfecto! > significa mayor que. Ejemplo: 10 > 5 es verdadero',
                ),
                Question(
                  question: 'Completa: ___ edad > 15:\n    print("Hola")',
                  type: QuestionType.fillInTheBlank,
                  options: ['if', 'else', 'print', 'edad'],
                  correctAnswer: 'if',
                  explanation: 'Bien! if edad > 15: pregunta "¿es mayor que 15?"',
                ),
                Question(
                  question: 'La sangría (espacios) es importante después de if',
                  type: QuestionType.trueFalse,
                  options: ['Verdadero', 'Falso'],
                  correctAnswer: 'Verdadero',
                  explanation: '¡Sí! Python necesita esos espacios para saber qué hacer cuando if es verdadero.',
                ),
              ],
            ),

            Lesson(
              id: 'lesson_3_2',
              title: 'Si No... Entonces 🔀',
              description: 'Dos caminos diferentes',
              type: LessonType.codeChallenge,
              xp: 30,
              content: '''
🛤️ Dos caminos posibles

En la vida:
SI hace frío → uso abrigo
SI NO → uso playera

En Python:
if hace frío:
    print("Usar abrigo")
else:
    print("Usar playera")

📝 else significa "SI NO"

🎯 ESTRUCTURA COMPLETA:
if condición:
    haz esto SI es verdad
else:
    haz esto SI NO es verdad

🌟 EJEMPLO: Videojuego
puntos = 50

if puntos >= 100:
    print("¡Ganaste! 🏆")
else:
    print("Sigue intentando 💪")

¿Qué pasa?
1. ¿50 es mayor o igual a 100?
2. NO
3. Entonces va al else
4. Muestra: Sigue intentando 💪

🎮 EJEMPLO: Edad
edad = 10

if edad >= 13:
    print("Puedes jugar este juego")
else:
    print("Eres muy pequeño")

Resultado: Eres muy pequeño
(porque 10 NO es >= 13)

💡 PIENSA EN UN SEMÁFORO:
if luz == "verde":
    print("Avanza")
else:
    print("Detente")

Solo HAY 2 OPCIONES:
✅ Verde → Avanza
❌ No verde → Detente
''',
              questions: [
                Question(
                  question: 'else se usa cuando if es FALSO',
                  type: QuestionType.trueFalse,
                  options: ['Verdadero', 'Falso'],
                  correctAnswer: 'Verdadero',
                  explanation: '¡Exacto! else es el plan B, cuando if no se cumple.',
                ),
                Question(
                  question: '¿Qué muestra?\npuntos = 80\nif puntos >= 100:\n    print("A")\nelse:\n    print("B")',
                  type: QuestionType.multipleChoice,
                  options: ['B', 'A', 'Ambos', 'Nada'],
                  correctAnswer: 'B',
                  explanation: 'Correcto! 80 NO es >= 100, entonces va al else y muestra "B"',
                ),
                Question(
                  question: 'Completa: if edad < 18:\n    print("Menor")\n___:\n    print("Mayor")',
                  type: QuestionType.fillInTheBlank,
                  options: ['else', 'if', 'print', 'edad'],
                  correctAnswer: 'else',
                  explanation: 'Perfecto! else es la alternativa cuando if es falso.',
                ),
                Question(
                  question: 'Ordena: if x > 5: ... else: ...',
                  type: QuestionType.dragAndDrop,
                  options: ['if x > 5:', 'print("Grande")', 'else:', 'print("Pequeño")'],
                  correctAnswer: 'if x > 5:\nprint("Grande")\nelse:\nprint("Pequeño")',
                  explanation: '¡Excelente! if primero, luego else como alternativa.',
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // NIVEL INTERMEDIO
  static Level getIntermediateLevel() {
    return Level(
      id: 'intermediate',
      name: 'Intermedio',
      description: 'Lleva tus habilidades al siguiente nivel',
      difficulty: LevelDifficulty.intermediate,
      requiredXP: 500,
      icon: '🚀',
      units: [
        Unit(
          id: 'unit4',
          title: 'Bucles',
          orderIndex: 0,
          totalXP: 300,
          lessons: [
            Lesson(
              id: 'lesson_4_1',
              title: 'For Loop 🔁',
              description: 'Repite acciones',
              type: LessonType.theory,
              xp: 25,
              content: '''
for repite código:

for i in range(5):
    print("¡Hola!")
    
Esto imprime ¡Hola! 5 veces
''',
              questions: [
                Question(
                  question: '¿Cuántas veces se ejecuta?\nfor i in range(3):\n    print("Python")',
                  type: QuestionType.multipleChoice,
                  options: ['1', '2', '3', '4'],
                  correctAnswer: '3',
                  explanation: 'range(3) repite 3 veces: 0, 1, 2',
                ),
              ],
            ),
          ],
        ),

        Unit(
          id: 'unit5',
          title: 'Listas',
          orderIndex: 1,
          totalXP: 350,
          lessons: [
            Lesson(
              id: 'lesson_5_1',
              title: 'Listas Mágicas 📝',
              description: 'Guarda múltiples valores',
              type: LessonType.theory,
              xp: 30,
              content: '''
Las listas guardan varios datos:

frutas = ["manzana", "pera", "uva"]
numeros = [1, 2, 3, 4, 5]

Acceso: frutas[0] = "manzana"
''',
              questions: [
                Question(
                  question: 'Crea una lista de tus 3 colores favoritos',
                  type: QuestionType.code,
                  options: [],
                  correctAnswer: 'colores = [',
                  explanation: 'Las listas usan corchetes []',
                  codeTemplate: 'colores = [___, ___, ___]',
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // NIVEL AVANZADO
  static Level getAdvancedLevel() {
    return Level(
      id: 'advanced',
      name: 'Avanzado',
      description: 'Conviértete en un maestro',
      difficulty: LevelDifficulty.advanced,
      requiredXP: 1500,
      icon: '🏆',
      units: [
        Unit(
          id: 'unit6',
          title: 'Funciones',
          orderIndex: 0,
          totalXP: 400,
          lessons: [
            Lesson(
              id: 'lesson_6_1',
              title: 'Crea Funciones 🛠️',
              description: 'Organiza tu código',
              type: LessonType.theory,
              xp: 35,
              content: '''
Las funciones son bloques reutilizables:

def saludar(nombre):
    print(f"¡Hola {nombre}!")
    
saludar("Ana")  # ¡Hola Ana!
''',
              questions: [
                Question(
                  question: 'Crea una función que sume dos números',
                  type: QuestionType.code,
                  options: [],
                  correctAnswer: 'def suma(a, b):\n    return a + b',
                  explanation: 'def define funciones, return devuelve valores',
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // NIVEL PRÁCTICA
  static Level getPracticeLevel() {
    return Level(
      id: 'practice',
      name: 'Zona de Práctica',
      description: 'Desafíos y minijuegos',
      difficulty: LevelDifficulty.practice,
      requiredXP: 0,
      icon: '🎮',
      units: [
        Unit(
          id: 'unit7',
          title: 'Mini Juegos',
          orderIndex: 0,
          totalXP: 500,
          lessons: [
            Lesson(
              id: 'game_1',
              title: '🎯 Code Hunter',
              description: '¡Caza los bugs antes de que escapen!',
              type: LessonType.quiz,
              xp: 50,
              content: 'Juego arcade: Toca los códigos con errores que caen desde arriba. ¡Sube de nivel y consigue puntos!',
              questions: [],
            ),

            Lesson(
              id: 'game_2',
              title: '⚡ Speed Typing',
              description: '¡Escribe código a toda velocidad!',
              type: LessonType.codeChallenge,
              xp: 60,
              content: 'Desafío de velocidad: Escribe los comandos de Python correctamente antes de que se acabe el tiempo. ¡Haz combos!',
              questions: [],
            ),

            Lesson(
              id: 'game_3',
              title: '🧠 Memory Match',
              description: 'Encuentra las parejas código-emoji',
              type: LessonType.dragAndDrop,
              xp: 40,
              content: 'Juego de memoria: Empareja comandos de Python con sus emojis. ¡Completa el tablero rápido!',
              questions: [],
            ),
          ],
        ),
      ],
    );
  }
}
