import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

class SpeedTypingGame extends StatefulWidget {
  const SpeedTypingGame({Key? key}) : super(key: key);

  @override
  State<SpeedTypingGame> createState() => _SpeedTypingGameState();
}

class _SpeedTypingGameState extends State<SpeedTypingGame> with TickerProviderStateMixin {
  final List<String> pythonCommands = [
    'print("Hola")',
    'x = 10',
    'if x > 5:',
    'for i in range(10):',
    'def suma(a, b):',
    'return a + b',
    'import random',
    'len(lista)',
    'while True:',
    'list = [1, 2, 3]',
    'dict = {"key": "value"}',
    'x += 1',
    'break',
    'continue',
    'else:',
    'elif x == 5:',
    'try:',
    'except:',
    'finally:',
    'with open("file"):',
  ];

  String currentCommand = '';
  String userInput = '';
  int score = 0;
  int combo = 0;
  int maxCombo = 0;
  int commandsCompleted = 0;
  double timeRemaining = 30.0;
  bool gameStarted = false;
  Timer? gameTimer;
  TextEditingController textController = TextEditingController();
  late AnimationController _shakeController;
  late AnimationController _successController;
  bool showSuccess = false;
  Color bgColor = const Color(0xFF011826);

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _successController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    generateNewCommand();
  }

  void startGame() {
    setState(() {
      gameStarted = true;
      score = 0;
      combo = 0;
      commandsCompleted = 0;
      timeRemaining = 30.0;
    });

    gameTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        timeRemaining -= 0.1;
        if (timeRemaining <= 0) {
          endGame();
        }
      });
    });
  }

  void generateNewCommand() {
    final random = Random();
    setState(() {
      currentCommand = pythonCommands[random.nextInt(pythonCommands.length)];
      userInput = '';
      textController.clear();
    });
  }

  void checkInput(String value) {
    setState(() {
      userInput = value;

      // Verificar si coincide exactamente
      if (value == currentCommand) {
        // ¡Correcto!
        final points = 10 + (combo * 2);
        score += points;
        combo++;
        if (combo > maxCombo) maxCombo = combo;
        commandsCompleted++;
        timeRemaining += 2; // Bonus de tiempo

        // Animación de éxito
        showSuccess = true;
        _successController.forward().then((_) {
          _successController.reverse();
          setState(() {
            showSuccess = false;
          });
        });

        // Cambiar color de fondo temporalmente
        bgColor = Colors.green.shade900;
        Future.delayed(const Duration(milliseconds: 200), () {
          setState(() {
            bgColor = const Color(0xFF011826);
          });
        });

        generateNewCommand();
      } else if (!currentCommand.startsWith(value) && value.isNotEmpty) {
        // Error
        combo = 0;
        _shakeController.forward().then((_) => _shakeController.reverse());

        // Cambiar color de fondo temporalmente
        bgColor = Colors.red.shade900;
        Future.delayed(const Duration(milliseconds: 200), () {
          setState(() {
            bgColor = const Color(0xFF011826);
          });
        });
      }
    });
  }

  void endGame() {
    gameTimer?.cancel();
    setState(() {
      gameStarted = false;
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Text('⚡ '),
            Text('¡Tiempo Agotado!', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$score',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Color(0xFF00C3FF)),
            ),
            const Text('PUNTOS', style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text('$commandsCompleted', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const Text('Comandos', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Column(
                  children: [
                    Text('$maxCombo', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange)),
                    const Text('Mejor Combo', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text('XP: +${score ~/ 2}', style: const TextStyle(color: Colors.green)),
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
              startGame();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00C3FF),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
            child: const Text('Reintentar'),
          ),
        ],
      ),
    );
  }

  Future<bool> _onWillPop() async {
    gameTimer?.cancel();
    
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF011826),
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
      if (!gameStarted) {
        startGame();
      } else {
        gameTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
          setState(() {
            timeRemaining -= 0.1;
            if (timeRemaining <= 0) {
              endGame();
            }
          });
        });
      }
      return false;
    }
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    textController.dispose();
    _shakeController.dispose();
    _successController.dispose();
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
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [bgColor, bgColor.withBlue(bgColor.blue + 20)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // HUD
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('⚡ Speed Coding', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                        Text('Combo: x$combo', style: TextStyle(color: combo > 5 ? Colors.orange : Colors.white70, fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('⏱️ ${timeRemaining.toStringAsFixed(1)}s', style: TextStyle(color: timeRemaining < 10 ? Colors.red : Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        Text('⭐ $score', style: const TextStyle(color: Color(0xFF00C3FF), fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                if (!gameStarted)
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('⚡', style: TextStyle(fontSize: 80)),
                          const SizedBox(height: 20),
                          const Text(
                            'ESCRIBE RÁPIDO',
                            style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            '👀 Mira el texto\n⌨️ Cópialo exacto\n⚡ ¡Lo más rápido que puedas!',
                            style: TextStyle(color: Colors.white70, fontSize: 18, height: 1.5),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 40),
                          ElevatedButton(
                            onPressed: startGame,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF00C3FF),
                              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            ),
                            child: const Text('INICIAR', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Código a escribir
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: const Color(0xFF00C3FF), width: 2),
                          ),
                          child: Column(
                            children: [
                              const Text('Escribe esto:', style: TextStyle(color: Colors.white70, fontSize: 14)),
                              const SizedBox(height: 10),
                              Text(
                                currentCommand,
                                style: const TextStyle(
                                  color: Color(0xFF00C3FF),
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Courier',
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Animación de éxito
                        if (showSuccess)
                          ScaleTransition(
                            scale: Tween<double>(begin: 0.5, end: 1.5).animate(_successController),
                            child: Text(
                              '+${10 + ((combo - 1) * 2)} pts',
                              style: const TextStyle(
                                color: Colors.green,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                        const SizedBox(height: 20),

                        // Input del usuario con animación de shake
                        AnimatedBuilder(
                          animation: _shakeController,
                          builder: (context, child) {
                            final offset = sin(_shakeController.value * 2 * pi) * 10;
                            return Transform.translate(
                              offset: Offset(offset, 0),
                              child: child,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: TextField(
                              controller: textController,
                              autofocus: true,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontFamily: 'Courier',
                              ),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Empieza a escribir...',
                                hintStyle: TextStyle(color: Colors.white30),
                              ),
                              onChanged: checkInput,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Indicador visual de progreso
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(currentCommand.length, (index) {
                            final isTyped = index < userInput.length;
                            final isCorrect = isTyped && userInput[index] == currentCommand[index];
                            
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isTyped
                                    ? (isCorrect ? Colors.green : Colors.red)
                                    : Colors.white.withOpacity(0.3),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }
}
