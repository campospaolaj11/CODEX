import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../data/lessons_data.dart';
import 'lesson_screen.dart';
import 'minigames/code_hunter_game.dart';
import 'minigames/speed_typing_game.dart';
import 'minigames/memory_match_game.dart';

class LessonsListScreen extends StatefulWidget {
  const LessonsListScreen({super.key});

  @override
  State<LessonsListScreen> createState() => _LessonsListScreenState();
}

class _LessonsListScreenState extends State<LessonsListScreen> {
  final List<Level> levels = LessonsData.getAllLevels();
  UserProgress userProgress = UserProgress();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lecciones de Python'),
        backgroundColor: const Color(0xFF011826),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF00C3FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Text('⚡', style: TextStyle(fontSize: 16)),
                    const SizedBox(width: 5),
                    Text(
                      '${userProgress.totalXP} XP',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF011826), Color(0xFF012a3a)],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: levels.length,
          itemBuilder: (context, levelIndex) {
            final level = levels[levelIndex];
            final isLocked = userProgress.totalXP < level.requiredXP;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Encabezado del nivel
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      Text(level.icon, style: const TextStyle(fontSize: 32)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              level.name,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              level.description,
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                      if (isLocked)
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.grey[800],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            children: [
                              const Icon(Icons.lock, color: Colors.grey),
                              const SizedBox(height: 5),
                              Text(
                                '${level.requiredXP} XP',
                                style: const TextStyle(color: Colors.grey, fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),

                // Unidades del nivel
                ...level.units.map((unit) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: const Color(0xFF00C3FF).withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        title: Text(
                          unit.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        subtitle: Text(
                          '${unit.lessons.length} lecciones • ${unit.totalXP} XP',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFF00C3FF).withOpacity(0.2),
                          child: const Icon(
                            Icons.folder_outlined,
                            color: Color(0xFF00C3FF),
                          ),
                        ),
                        iconColor: Colors.white,
                        collapsedIconColor: Colors.white70,
                        children: unit.lessons.map((lesson) {
                          final isCompleted = userProgress.completedLessons[lesson.id] ?? false;
                          final isLessonLocked = isLocked || lesson.isLocked;

                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ListTile(
                              leading: Icon(
                                isCompleted
                                    ? Icons.check_circle
                                    : isLessonLocked
                                        ? Icons.lock
                                        : Icons.play_circle_outline,
                                color: isCompleted
                                    ? Colors.green
                                    : isLessonLocked
                                        ? Colors.grey
                                        : const Color(0xFF00C3FF),
                              ),
                              title: Text(
                                lesson.title,
                                style: const TextStyle(color: Colors.white),
                              ),
                              subtitle: Text(
                                '${lesson.xp} XP • ${lesson.questions.length} preguntas',
                                style: const TextStyle(color: Colors.white60),
                              ),
                              trailing: isLessonLocked
                                  ? null
                                  : const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: Colors.white70,
                                    ),
                              onTap: isLessonLocked
                                  ? null
                                  : () async {
                                      // Verificar si es un minijuego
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
                                    },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  );
                }).toList(),
              ],
            );
          },
        ),
      ),
    );
  }
}
