import 'package:flutter/material.dart';
import 'dart:math';

class TestQuestion {
  final String question;
  final List<String> options;
  final String correctAnswer;
  final String difficulty;

  TestQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.difficulty,
  });
}

class SkillTestScreen extends StatefulWidget {
  const SkillTestScreen({Key? key}) : super(key: key);

  @override
  State<SkillTestScreen> createState() => _SkillTestScreenState();
}

class _SkillTestScreenState extends State<SkillTestScreen> with TickerProviderStateMixin {
  int currentQuestion = 0;
  int correctAnswers = 0;
  bool showFeedback = false;
  bool isCorrect = false;
  String? selectedAnswer;
  late AnimationController _progressController;
  late AnimationController _checkmarkController;

  final List<TestQuestion> questions = [
    // PRINCIPIANTE (0-3 correctas)
    TestQuestion(
      question: '¿Qué hace este código?\nprint("Hola")',
      options: ['Muestra "Hola" en pantalla', 'Guarda "Hola"', 'Borra "Hola"', 'Calcula "Hola"'],
      correctAnswer: 'Muestra "Hola" en pantalla',
      difficulty: 'beginner',
    ),
    TestQuestion(
      question: '¿Cómo se guarda un valor en una variable?',
      options: ['x = 10', 'x == 10', 'x: 10', 'var x = 10'],
      correctAnswer: 'x = 10',
      difficulty: 'beginner',
    ),
    TestQuestion(
      question: '¿Qué símbolo se usa para sumar en Python?',
      options: ['+', 'add', 'sum', '&'],
      correctAnswer: '+',
      difficulty: 'beginner',
    ),

    // INTERMEDIO (4-6 correctas)
    TestQuestion(
      question: '¿Qué imprime este código?\nfor i in range(3):\n    print(i)',
      options: ['0 1 2', '1 2 3', '0 1 2 3', 'Error'],
      correctAnswer: '0 1 2',
      difficulty: 'intermediate',
    ),
    TestQuestion(
      question: '¿Cómo se accede al primer elemento de una lista?',
      options: ['lista[0]', 'lista[1]', 'lista.first()', 'first(lista)'],
      correctAnswer: 'lista[0]',
      difficulty: 'intermediate',
    ),
    TestQuestion(
      question: '¿Qué hace el método .append() en Python?',
      options: ['Agrega un elemento al final de la lista', 'Borra un elemento', 'Ordena la lista', 'Cuenta elementos'],
      correctAnswer: 'Agrega un elemento al final de la lista',
      difficulty: 'intermediate',
    ),

    // AVANZADO (7+ correctas)
    TestQuestion(
      question: '¿Qué devuelve esta función?\ndef suma(*args):\n    return sum(args)',
      options: ['La suma de todos los argumentos', 'Error de sintaxis', 'El primer argumento', 'Una tupla'],
      correctAnswer: 'La suma de todos los argumentos',
      difficulty: 'advanced',
    ),
    TestQuestion(
      question: '¿Qué es una list comprehension?',
      options: ['[x*2 for x in lista]', 'Una función de lista', 'Un tipo de bucle', 'Un método especial'],
      correctAnswer: '[x*2 for x in lista]',
      difficulty: 'advanced',
    ),
    TestQuestion(
      question: '¿Cuál es la diferencia entre "==" y "is"?',
      options: ['"==" compara valores, "is" compara identidad', 'Son lo mismo', '"is" es más rápido', '"==" es para strings'],
      correctAnswer: '"==" compara valores, "is" compara identidad',
      difficulty: 'advanced',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _checkmarkController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    questions.shuffle(Random());
  }

  void checkAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
      isCorrect = answer == questions[currentQuestion].correctAnswer;
      showFeedback = true;

      if (isCorrect) {
        correctAnswers++;
        _checkmarkController.forward();
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
        showFeedback = false;
        isCorrect = false;
      });
      _checkmarkController.reset();
      _progressController.forward();
    } else {
      showResults();
    }
  }

  void skipTest() {
    Navigator.pop(context, {
      'level': 'beginner',
      'skipped': true,
      'totalXP': 0,
    });
  }

  void showResults() {
    String level;
    String emoji;
    String title;
    String description;
    int bonusXP;

    if (correctAnswers <= 3) {
      level = 'beginner';
      emoji = '🌱';
      title = 'Principiante';
      description = '¡Perfecto para empezar! Comenzaremos desde lo básico de Python.';
      bonusXP = 50;
    } else if (correctAnswers <= 6) {
      level = 'intermediate';
      emoji = '🚀';
      title = 'Intermedio';
      description = '¡Ya sabes lo básico! Te saltarás las lecciones introductorias.';
      bonusXP = 500;
    } else {
      level = 'advanced';
      emoji = '🏆';
      title = 'Avanzado';
      description = '¡Eres un experto! Accederás directamente a contenido avanzado.';
      bonusXP = 1500;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF011826), Color(0xFF00C3FF)],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 80)),
              const SizedBox(height: 20),
              Text(
                '¡Tu nivel es $title!',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),
              Text(
                description,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              '$correctAnswers/${questions.length}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'Respuestas correctas',
                              style: TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              '+$bonusXP',
                              style: const TextStyle(
                                color: Color(0xFF00FF00),
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'XP de Bono',
                              style: TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context, {
                      'level': level,
                      'skipped': false,
                      'totalXP': bonusXP,
                      'correctAnswers': correctAnswers,
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF011826),
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    '¡Empezar a Aprender!',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _progressController.dispose();
    _checkmarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];
    final progress = (currentQuestion + 1) / questions.length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF011826), Color(0xFF012a3a)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '🎯 Test de Nivel',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: skipTest,
                          child: const Text(
                            'Omitir',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: progress,
                              backgroundColor: Colors.white.withOpacity(0.2),
                              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00C3FF)),
                              minHeight: 8,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '${currentQuestion + 1}/${questions.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Pregunta
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFF00C3FF).withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: Text(
                          question.question,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Opciones
                      ...question.options.map((option) {
                        final isSelected = selectedAnswer == option;
                        final isCorrectOption = option == question.correctAnswer;
                        
                        Color cardColor = Colors.white.withOpacity(0.1);
                        Color borderColor = const Color(0xFF00C3FF).withOpacity(0.3);
                        
                        if (showFeedback && isSelected) {
                          if (isCorrect) {
                            cardColor = Colors.green.withOpacity(0.3);
                            borderColor = Colors.green;
                          } else {
                            cardColor = Colors.red.withOpacity(0.3);
                            borderColor = Colors.red;
                          }
                        } else if (showFeedback && isCorrectOption) {
                          cardColor = Colors.green.withOpacity(0.2);
                          borderColor = Colors.green.withOpacity(0.5);
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: InkWell(
                            onTap: showFeedback ? null : () => checkAnswer(option),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: cardColor,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: borderColor, width: 2),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      option,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  if (showFeedback && isSelected)
                                    AnimatedBuilder(
                                      animation: _checkmarkController,
                                      builder: (context, child) {
                                        return Transform.scale(
                                          scale: _checkmarkController.value,
                                          child: Text(
                                            isCorrect ? '✅' : '❌',
                                            style: const TextStyle(fontSize: 24),
                                          ),
                                        );
                                      },
                                    ),
                                  if (showFeedback && !isSelected && isCorrectOption)
                                    const Text('✅', style: TextStyle(fontSize: 24)),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),

                      // Botón continuar
                      if (showFeedback) ...[
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: nextQuestion,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF00C3FF),
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: Text(
                              currentQuestion < questions.length - 1
                                  ? 'Siguiente Pregunta →'
                                  : 'Ver Resultados 🎉',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
