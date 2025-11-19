import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

class MemoryMatchGame extends StatefulWidget {
  const MemoryMatchGame({Key? key}) : super(key: key);

  @override
  State<MemoryMatchGame> createState() => _MemoryMatchGameState();
}

class _MemoryMatchGameState extends State<MemoryMatchGame> with TickerProviderStateMixin {
  List<MemoryCard> cards = [];
  MemoryCard? firstCard;
  MemoryCard? secondCard;
  bool canFlip = true;
  int moves = 0;
  int matches = 0;
  int score = 0;
  Timer? gameTimer;
  int secondsElapsed = 0;

  final Map<String, String> pythonPairs = {
    'print()': '📄',
    'if/else': '🔀',
    'for': '🔁',
    'def': '🛠️',
    'list': '📋',
    'dict': '📚',
    'import': '📦',
    'class': '🏛️',
    'try': '🛡️',
    'return': '↩️',
    'while': '♾️',
    'True': '✅',
    'False': '❌',
    'len()': '📏',
    'input()': '⌨️',
  };

  late AnimationController _flipController;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    initializeGame();
  }

  void initializeGame() {
    cards.clear();
    final selectedPairs = pythonPairs.entries.take(8).toList();
    
    for (var pair in selectedPairs) {
      cards.add(MemoryCard(id: '${pair.key}_1', text: pair.key, emoji: pair.value, type: CardType.text));
      cards.add(MemoryCard(id: '${pair.value}_2', text: pair.key, emoji: pair.value, type: CardType.emoji));
    }

    cards.shuffle(Random());

    gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        secondsElapsed++;
      });
    });
  }

  void flipCard(MemoryCard card) {
    if (!canFlip || card.isFlipped || card.isMatched) return;

    setState(() {
      card.isFlipped = true;

      if (firstCard == null) {
        firstCard = card;
      } else if (secondCard == null) {
        secondCard = card;
        moves++;
        canFlip = false;

        // Verificar match
        Future.delayed(const Duration(milliseconds: 800), () {
          checkMatch();
        });
      }
    });
  }

  void checkMatch() {
    if (firstCard!.text == secondCard!.text) {
      // ¡Match!
      setState(() {
        firstCard!.isMatched = true;
        secondCard!.isMatched = true;
        matches++;
        score += 100 - (moves * 2);
        
        firstCard = null;
        secondCard = null;
        canFlip = true;

        // Verificar si ganó
        if (matches == pythonPairs.length) {
          endGame(true);
        }
      });
    } else {
      // No match
      setState(() {
        firstCard!.isFlipped = false;
        secondCard!.isFlipped = false;
        firstCard = null;
        secondCard = null;
        canFlip = true;
      });
    }
  }

  void endGame(bool won) {
    gameTimer?.cancel();
    
    final timeBonus = max(0, 300 - secondsElapsed);
    final totalScore = score + timeBonus;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Text(won ? '🎉 ' : '⏱️ '),
            Text(won ? '¡Ganaste!' : '¡Tiempo Agotado!', style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$totalScore',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Color(0xFF00C3FF)),
            ),
            const Text('PUNTOS TOTALES', style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text('$moves', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const Text('Movimientos', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Column(
                  children: [
                    Text('$secondsElapsed s', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const Text('Tiempo', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text('XP: +${totalScore ~/ 2}', style: const TextStyle(color: Colors.green)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context, totalScore ~/ 2);
            },
            child: const Text('Salir'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                matches = 0;
                moves = 0;
                score = 0;
                secondsElapsed = 0;
                firstCard = null;
                secondCard = null;
                canFlip = true;
              });
              initializeGame();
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
      gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          secondsElapsed++;
        });
      });
      return false;
    }
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    _flipController.dispose();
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
            colors: [Color(0xFF011826), Color(0xFF012a3a)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // HUD
              Container(
                padding: const EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('🧠 Memory Match', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        Text('Matches: $matches/${pythonPairs.length}', style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('⏱️ $secondsElapsed s', style: const TextStyle(color: Colors.white, fontSize: 18)),
                        Text('🎯 $moves movimientos', style: const TextStyle(color: Color(0xFF00C3FF))),
                      ],
                    ),
                  ],
                ),
              ),

              // Grid de cartas
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: cards.length,
                  itemBuilder: (context, index) {
                    final card = cards[index];
                    return GestureDetector(
                      onTap: () => flipCard(card),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        decoration: BoxDecoration(
                          color: card.isMatched
                              ? Colors.green.withOpacity(0.3)
                              : card.isFlipped
                                  ? Colors.white
                                  : const Color(0xFF00C3FF).withOpacity(0.8),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: card.isFlipped
                                  ? Colors.white.withOpacity(0.3)
                                  : const Color(0xFF00C3FF).withOpacity(0.3),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Center(
                          child: card.isMatched
                              ? const Text('✅', style: TextStyle(fontSize: 40))
                              : card.isFlipped
                                  ? card.type == CardType.emoji
                                      ? Text(card.emoji, style: const TextStyle(fontSize: 40))
                                      : Text(
                                          card.text,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Courier',
                                          ),
                                          textAlign: TextAlign.center,
                                        )
                                  : const Text('🐍', style: TextStyle(fontSize: 40)),
                        ),
                      ),
                    );
                  },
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
                  '🧠 VOLTEA LAS TARJETAS\n🎯 Encuentra 2 que sean pareja\n💡 Código y Emoji que van juntos',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, height: 1.4),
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

class MemoryCard {
  final String id;
  final String text;
  final String emoji;
  final CardType type;
  bool isFlipped;
  bool isMatched;

  MemoryCard({
    required this.id,
    required this.text,
    required this.emoji,
    required this.type,
    this.isFlipped = false,
    this.isMatched = false,
  });
}

enum CardType { text, emoji }
