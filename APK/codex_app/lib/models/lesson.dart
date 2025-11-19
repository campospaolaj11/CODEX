class Lesson {
  final String id;
  final String title;
  final String description;
  final LessonType type;
  final String content;
  final List<Question> questions;
  final int xp;
  final bool isLocked;

  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.content,
    required this.questions,
    required this.xp,
    this.isLocked = false,
  });
}

enum LessonType {
  theory,
  practice,
  quiz,
  fillInTheBlank,
  dragAndDrop,
  codeChallenge,
  multipleChoice,
}

class Question {
  final String question;
  final QuestionType type;
  final List<String> options;
  final String correctAnswer;
  final String explanation;
  final String? codeTemplate;

  Question({
    required this.question,
    required this.type,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
    this.codeTemplate,
  });
}

enum QuestionType {
  multipleChoice,
  fillInTheBlank,
  dragAndDrop,
  code,
  trueFalse,
}

class Level {
  final String id;
  final String name;
  final String description;
  final LevelDifficulty difficulty;
  final List<Unit> units;
  final int requiredXP;
  final String icon;

  Level({
    required this.id,
    required this.name,
    required this.description,
    required this.difficulty,
    required this.units,
    required this.requiredXP,
    required this.icon,
  });
}

enum LevelDifficulty {
  beginner,
  intermediate,
  advanced,
  practice,
}

class Unit {
  final String id;
  final String title;
  final List<Lesson> lessons;
  final int orderIndex;
  final bool isCompleted;
  final int totalXP;

  Unit({
    required this.id,
    required this.title,
    required this.lessons,
    required this.orderIndex,
    this.isCompleted = false,
    required this.totalXP,
  });
}

class UserProgress {
  int totalXP;
  int streak;
  int lessonsCompleted;
  Map<String, bool> completedLessons;
  String currentLevel;

  UserProgress({
    this.totalXP = 0,
    this.streak = 0,
    this.lessonsCompleted = 0,
    Map<String, bool>? completedLessons,
    this.currentLevel = 'beginner',
  }) : completedLessons = completedLessons ?? {};
}
