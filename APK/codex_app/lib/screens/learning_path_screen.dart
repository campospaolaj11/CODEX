import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../data/lessons_data.dart';
import 'lesson_screen.dart';
import 'minigames/code_hunter_game.dart';
import 'minigames/speed_typing_game.dart';
import 'minigames/memory_match_game.dart';
import 'dart:math';

class LearningPathScreen extends StatefulWidget {
  final String userLevel;
  final int initialXP;

  const LearningPathScreen({
    Key? key,
    this.userLevel = 'beginner',
    this.initialXP = 0,
  }) : super(key: key);

  @override
  State<LearningPathScreen> createState() => _LearningPathScreenState();
}

class _LearningPathScreenState extends State<LearningPathScreen> with TickerProviderStateMixin {
  final List<Level> levels = LessonsData.getAllLevels();
  late UserProgress userProgress;
  final ScrollController _scrollController = ScrollController();
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    userProgress = UserProgress(totalXP: widget.initialXP);
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final currentLevel = levels.firstWhere(
      (level) => level.id == widget.userLevel,
      orElse: () => levels.first,
    );

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF002240), Color(0xFF011826)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header con nivel actual
              _buildHeader(currentLevel),

              // Mapa de ruta scrolleable
              Expanded(
                child: Stack(
                  children: [
                    // Patrón de puntos de fondo
                    ...List.generate(100, (index) {
                      final random = Random(index);
                      return Positioned(
                        left: random.nextDouble() * MediaQuery.of(context).size.width,
                        top: random.nextDouble() * screenHeight * 3,
                        child: Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFF00C3FF).withOpacity(0.3),
                            shape: BoxShape.circle,
                          ),
                        ),
                      );
                    }),

                    // Camino con lecciones
                    SingleChildScrollView(
                      controller: _scrollController,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Column(
                          children: _buildLessonPath(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(Level currentLevel) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${currentLevel.icon} ${currentLevel.name}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    currentLevel.description,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF00C3FF),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00C3FF).withOpacity(0.5),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Text('⚡', style: TextStyle(fontSize: 18)),
                    const SizedBox(width: 5),
                    Text(
                      '${userProgress.totalXP}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: userProgress.totalXP / (currentLevel.requiredXP + 1000),
              backgroundColor: Colors.white.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00C3FF)),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildLessonPath() {
    List<Widget> pathWidgets = [];
    int globalLessonIndex = 0;
    Lesson? previousLesson;

    for (var level in levels) {
      final isLevelLocked = userProgress.totalXP < level.requiredXP;

      // Separador de nivel
      if (level != levels.first) {
        pathWidgets.add(_buildLevelDivider(level, isLevelLocked));
      }

      for (var unit in level.units) {
        for (var lesson in unit.lessons) {
          final isCompleted = userProgress.completedLessons[lesson.id] ?? false;
          final isLessonLocked = isLevelLocked || lesson.isLocked;
          final isNextLesson = !isLessonLocked && !isCompleted && 
                               (previousLesson == null || 
                                userProgress.completedLessons[previousLesson.id] == true);

          // Alternar posición (izquierda, centro, derecha)
          final alignment = _getAlignment(globalLessonIndex);

          pathWidgets.add(_buildLessonNode(
            lesson,
            unit,
            alignment,
            isCompleted,
            isLessonLocked,
            isNextLesson,
          ));

          previousLesson = lesson;
          globalLessonIndex++;
        }
      }
    }

    return pathWidgets;
  }

  Alignment _getAlignment(int index) {
    final positions = [
      Alignment.centerLeft,
      Alignment.center,
      Alignment.centerRight,
      Alignment.center,
    ];
    return positions[index % positions.length];
  }

  Widget _buildLevelDivider(Level level, bool isLocked) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 30),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: 2,
            color: isLocked 
                ? Colors.white.withOpacity(0.2)
                : const Color(0xFF00C3FF).withOpacity(0.5),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF011826),
              border: Border.all(
                color: isLocked 
                    ? Colors.white.withOpacity(0.3)
                    : const Color(0xFF00C3FF),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(level.icon, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 10),
                Text(
                  level.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (isLocked) ...[
                  const SizedBox(width: 10),
                  const Icon(Icons.lock, color: Colors.white70, size: 20),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonNode(
    Lesson lesson,
    Unit unit,
    Alignment alignment,
    bool isCompleted,
    bool isLocked,
    bool isNextLesson,
  ) {
    Color nodeColor;
    IconData iconData;
    Color glowColor;

    if (isCompleted) {
      nodeColor = Colors.green;
      iconData = Icons.check_circle;
      glowColor = Colors.green;
    } else if (isLocked) {
      nodeColor = Colors.grey;
      iconData = Icons.lock;
      glowColor = Colors.transparent;
    } else if (isNextLesson) {
      nodeColor = const Color(0xFF00C3FF);
      iconData = Icons.play_circle_filled;
      glowColor = const Color(0xFF00C3FF);
    } else {
      nodeColor = Colors.white;
      iconData = Icons.circle_outlined;
      glowColor = Colors.transparent;
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15),
      child: Column(
        children: [
          // Línea conectora
          if (alignment != Alignment.centerLeft)
            Container(
              height: 40,
              width: 4,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    isCompleted ? Colors.green.withOpacity(0.5) : const Color(0xFF00C3FF).withOpacity(0.3),
                    isCompleted ? Colors.green.withOpacity(0.3) : const Color(0xFF00C3FF).withOpacity(0.1),
                  ],
                ),
              ),
            ),

          // Nodo de la lección
          Align(
            alignment: alignment,
            child: GestureDetector(
              onTap: isLocked ? null : () => _openLesson(lesson),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Glow animado para siguiente lección
                  if (isNextLesson)
                    AnimatedBuilder(
                      animation: _pulseController,
                      builder: (context, child) {
                        return Container(
                          width: 120 + (_pulseController.value * 20),
                          height: 120 + (_pulseController.value * 20),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: glowColor.withOpacity(0.3),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                  // Nodo principal
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: nodeColor.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border: Border.all(color: nodeColor, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: glowColor.withOpacity(0.5),
                          blurRadius: 15,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: Icon(
                      iconData,
                      size: 50,
                      color: nodeColor,
                    ),
                  ),

                  // Badge de XP
                  if (!isLocked)
                    Positioned(
                      bottom: -5,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: isCompleted ? Colors.green : const Color(0xFF00C3FF),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Text(
                          '+${lesson.xp} XP',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Título de la lección
          const SizedBox(height: 15),
          Container(
            width: 200,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isCompleted 
                    ? Colors.green.withOpacity(0.5)
                    : const Color(0xFF00C3FF).withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                Text(
                  lesson.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 5),
                Text(
                  unit.title,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openLesson(Lesson lesson) async {
    Widget screen;
    if (lesson.id == 'game_1') {
      screen = const CodeHunterGame();
    } else if (lesson.id == 'game_2') {
      screen = const SpeedTypingGame();
    } else if (lesson.id == 'game_3') {
      screen = const MemoryMatchGame();
    } else {
      screen = LessonScreen(lesson: lesson);
    }

    final xpEarned = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );

    if (xpEarned != null) {
      setState(() {
        userProgress.totalXP += xpEarned as int;
        userProgress.lessonsCompleted++;
        userProgress.completedLessons[lesson.id] = true;
      });
    }
  }
}
