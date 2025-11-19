import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

class CodeHunterGame extends StatefulWidget {
  const CodeHunterGame({Key? key}) : super(key: key);

  @override
  State<CodeHunterGame> createState() => _CodeHunterGameState();
}

class _CodeHunterGameState extends State<CodeHunterGame> with TickerProviderStateMixin {
  int score = 0;
  int timeLeft = 60;
  int level = 1;
  Timer? gameTimer;
  Timer? bugTimer;
  List<Bug> bugs = [];
  late AnimationController _explosionController;
  String? explosionAt;

  final List<String> bugCodes = [
    'print(Hola)',
    'if x = 5:',
    'for i in range(10',
    'def suma(a b):',
    'list = [1, 2, 3,',
    'x == "texto"',
    'while True',
    'import math as',
    'x = 10 / 0',
    'print("test)',
  ];

  final List<String> bugFixes = [
    'print("Hola")',
    'if x == 5:',
    'for i in range(10):',
    'def suma(a, b):',
    'list = [1, 2, 3]',
    'x = "texto"',
    'while True:',
    'import math',
    'x = 10 / 2',
    'print("test")',
  ];

  @override
  void initState() {
    super.initState();
    _explosionController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    startGame();
  }

  void startGame() {
    gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        timeLeft--;
        if (timeLeft <= 0) {
          endGame();
        }
      });
    });

    bugTimer = Timer.periodic(Duration(milliseconds: 1500 - (level * 100)), (timer) {
      if (bugs.length < 8) {
        spawnBug();
      }
    });
  }

  void spawnBug() {
    final random = Random();
    final index = random.nextInt(bugCodes.length);
    final bug = Bug(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      code: bugCodes[index],
      correctCode: bugFixes[index],
      x: random.nextDouble() * 0.8,
      y: -0.1,
      speed: 0.003 + (level * 0.001),
    );

    setState(() {
      bugs.add(bug);
    });

    // Mover el bug hacia abajo
    Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        final bugIndex = bugs.indexWhere((b) => b.id == bug.id);
        if (bugIndex != -1) {
          bugs[bugIndex].y += bugs[bugIndex].speed;

          // Si el bug llega al final, se pierde
          if (bugs[bugIndex].y > 1.0) {
            bugs.removeAt(bugIndex);
            timer.cancel();
          }
        } else {
          timer.cancel();
        }
      });
    });
  }

  void catchBug(Bug bug) {
    setState(() {
      bugs.removeWhere((b) => b.id == bug.id);
      score += 10 * level;
      explosionAt = bug.id;
    });

    _explosionController.forward().then((_) {
      _explosionController.reverse();
      setState(() {
        explosionAt = null;
      });
    });

    // Subir de nivel cada 100 puntos
    if (score % 100 == 0 && level < 5) {
      setState(() {
        level++;
        timeLeft += 10; // Bonus de tiempo
      });
    }
  }

  void endGame() {
    gameTimer?.cancel();
    bugTimer?.cancel();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Text('🎮 '),
            Text('¡Juego Terminado!', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Puntuación: $score',
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF00C3FF)),
            ),
            const SizedBox(height: 10),
            Text('Nivel alcanzado: $level'),
            const SizedBox(height: 10),
            Text('XP Ganado: +${score ~/ 2}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context, score ~/ 2);
            },
            child: const Text('Salir'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                score = 0;
                timeLeft = 60;
                level = 1;
                bugs.clear();
              });
              startGame();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00C3FF),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
            child: const Text('Jugar de Nuevo'),
          ),
        ],
      ),
    );
  }

  Future<bool> _onWillPop() async {
    gameTimer?.cancel();
    bugTimer?.cancel();
    
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1a0033),
        title: const Text('¿Salir del juego?', style: TextStyle(color: Colors.white)),
        content: const Text('Perderás todo tu progreso y no ganarás XP.', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Salir'),
          ),
        ],
      ),
    );

    if (shouldExit == true) {
      return true;
    } else {
      // Reanudar el juego
      startGame();
      return false;
    }
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    bugTimer?.cancel();
    _explosionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          final shouldPop = await _onWillPop();
          if (shouldPop && context.mounted) {
            Navigator.pop(context);
          }
        }
      },
      child: Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a0033), Color(0xFF330066)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // HUD
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('🎯 Code Hunter', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        Text('Nivel $level', style: const TextStyle(color: Colors.white70, fontSize: 14)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('⏱️ $timeLeft s', style: TextStyle(color: timeLeft < 10 ? Colors.red : Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('⭐ $score pts', style: const TextStyle(color: Color(0xFF00C3FF), fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),

              // Área de juego
              Expanded(
                child: Stack(
                  children: [
                    // Grid de fondo
                    ...List.generate(5, (i) => Positioned(
                      top: (i * 100.0),
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 1,
                        color: Colors.white.withOpacity(0.1),
                      ),
                    )),

                    // Bugs cayendo
                    ...bugs.map((bug) {
                      final screenHeight = MediaQuery.of(context).size.height - 200;
                      final screenWidth = MediaQuery.of(context).size.width;

                      return Positioned(
                        top: bug.y * screenHeight,
                        left: bug.x * screenWidth,
                        child: GestureDetector(
                          onTap: () => catchBug(bug),
                          child: TweenAnimationBuilder(
                            tween: Tween<double>(begin: 0.8, end: 1.2),
                            duration: const Duration(milliseconds: 500),
                            builder: (context, double scale, child) {
                              return Transform.scale(
                                scale: scale,
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.9),
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.red.withOpacity(0.5),
                                        blurRadius: 15,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text('🐛', style: TextStyle(fontSize: 24)),
                                      const SizedBox(width: 5),
                                      Text(
                                        bug.code,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontFamily: 'Courier',
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            onEnd: () {
                              // Loop de animación
                              setState(() {});
                            },
                          ),
                        ),
                      );
                    }).toList(),

                    // Explosiones
                    if (explosionAt != null)
                      Center(
                        child: ScaleTransition(
                          scale: Tween<double>(begin: 0.5, end: 2.0).animate(_explosionController),
                          child: const Text('💥', style: TextStyle(fontSize: 80)),
                        ),
                      ),
                  ],
                ),
              ),

              // Instrucciones
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: const Text(
                  '👆 ¡TOCA LOS CUADROS ROJOS ANTES DE QUE CAIGAN!\n🐛 Son errores de código que debes atrapar',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

class Bug {
  final String id;
  final String code;
  final String correctCode;
  double x;
  double y;
  final double speed;

  Bug({
    required this.id,
    required this.code,
    required this.correctCode,
    required this.x,
    required this.y,
    required this.speed,
  });
}
