import 'package:flutter/material.dart';
import '../models/lesson.dart';

class LessonScreen extends StatefulWidget {
  final Lesson lesson;

  const LessonScreen({Key? key, required this.lesson}) : super(key: key);

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> with TickerProviderStateMixin {
  int currentQuestionIndex = 0;
  int hearts = 3;
  int xpGained = 0;
  bool showContent = true;
  String? selectedAnswer;
  bool isCorrect = false;
  bool showFeedback = false;

  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _bounceAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  void checkAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
      isCorrect = answer.trim().toLowerCase() ==
          widget.lesson.questions[currentQuestionIndex].correctAnswer.trim().toLowerCase();
      showFeedback = true;

      if (isCorrect) {
        xpGained += 10;
        _bounceController.forward().then((_) => _bounceController.reverse());
      } else {
        hearts--;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestionIndex < widget.lesson.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswer = null;
        showFeedback = false;
        isCorrect = false;
      });
    } else {
      _showCompletionDialog();
    }
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Text('🎉 '),
            Text(
              '¡Lección Completada!',
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '+${widget.lesson.xp + xpGained} XP',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00C3FF),
              ),
            ),
            const SizedBox(height: 10),
            Text('Corazones restantes: $hearts ❤️'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context, xpGained + widget.lesson.xp);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00C3FF),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: const Text('Continuar', style: TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF011826),
        title: Text(widget.lesson.title),
        actions: [
          // Progreso
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                '${currentQuestionIndex + 1}/${widget.lesson.questions.length}',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          // Corazones
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: List.generate(
                3,
                (index) => Text(
                  index < hearts ? '❤️' : '🖤',
                  style: const TextStyle(fontSize: 20),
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
        child: SafeArea(
          child: showContent ? _buildContentView() : _buildQuestionView(),
        ),
      ),
    );
  }

  Widget _buildContentView() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.lesson.description,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF011826),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        widget.lesson.content,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  showContent = false;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C3FF),
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                '¡Empezar Práctica! 🚀',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionView() {
    final question = widget.lesson.questions[currentQuestionIndex];

    return Column(
      children: [
        // Barra de progreso
        LinearProgressIndicator(
          value: (currentQuestionIndex + 1) / widget.lesson.questions.length,
          backgroundColor: Colors.grey[800],
          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00C3FF)),
          minHeight: 8,
        ),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // XP Badge animado
                if (isCorrect && showFeedback)
                  ScaleTransition(
                    scale: _bounceAnimation,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '+10 XP',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 20),

                // Pregunta
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      question.question,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Tipo de pregunta
                Expanded(
                  child: _buildQuestionTypeWidget(question),
                ),

                // Feedback
                if (showFeedback) _buildFeedbackWidget(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuestionTypeWidget(Question question) {
    switch (question.type) {
      case QuestionType.multipleChoice:
        return _buildMultipleChoice(question);
      case QuestionType.trueFalse:
        return _buildTrueFalse(question);
      case QuestionType.fillInTheBlank:
        return _buildFillInTheBlank(question);
      case QuestionType.code:
        return _buildCodeChallenge(question);
      case QuestionType.dragAndDrop:
        return _buildDragAndDrop(question);
    }
  }

  Widget _buildMultipleChoice(Question question) {
    return ListView.builder(
      itemCount: question.options.length,
      itemBuilder: (context, index) {
        final option = question.options[index];
        final isSelected = selectedAnswer == option;
        Color cardColor = Colors.white;

        if (showFeedback && isSelected) {
          cardColor = isCorrect ? Colors.green[100]! : Colors.red[100]!;
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: InkWell(
            onTap: showFeedback ? null : () => checkAnswer(option),
            child: Card(
              elevation: isSelected ? 8 : 4,
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: BorderSide(
                  color: isSelected ? const Color(0xFF00C3FF) : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        option,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                    if (showFeedback && isSelected)
                      Text(
                        isCorrect ? '✅' : '❌',
                        style: const TextStyle(fontSize: 24),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTrueFalse(Question question) {
    return Row(
      children: [
        Expanded(
          child: _buildTrueFalseButton('Verdadero', '✅'),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: _buildTrueFalseButton('Falso', '❌'),
        ),
      ],
    );
  }

  Widget _buildTrueFalseButton(String answer, String emoji) {
    final isSelected = selectedAnswer == answer;
    Color cardColor = const Color(0xFF00C3FF);

    if (showFeedback && isSelected) {
      cardColor = isCorrect ? Colors.green : Colors.red;
    }

    return InkWell(
      onTap: showFeedback ? null : () => checkAnswer(answer),
      child: Card(
        elevation: 8,
        color: cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                emoji,
                style: const TextStyle(fontSize: 60),
              ),
              const SizedBox(height: 10),
              Text(
                answer,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFillInTheBlank(Question question) {
    return Column(
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: question.options.map((option) {
            final isSelected = selectedAnswer == option;
            return InkWell(
              onTap: showFeedback ? null : () => checkAnswer(option),
              child: Chip(
                label: Text(
                  option,
                  style: const TextStyle(fontSize: 18),
                ),
                backgroundColor: isSelected
                    ? (showFeedback
                        ? (isCorrect ? Colors.green : Colors.red)
                        : const Color(0xFF00C3FF))
                    : Colors.white,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                padding: const EdgeInsets.all(15),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCodeChallenge(Question question) {
    final controller = TextEditingController();

    return Column(
      children: [
        if (question.codeTemplate != null)
          Card(
            color: const Color(0xFF1e1e1e),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Text(
                question.codeTemplate!,
                style: const TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 16,
                  color: Colors.greenAccent,
                ),
              ),
            ),
          ),
        const SizedBox(height: 20),
        TextField(
          controller: controller,
          style: const TextStyle(
            fontFamily: 'Courier',
            fontSize: 16,
            color: Colors.white,
          ),
          decoration: InputDecoration(
            hintText: 'Escribe tu código aquí...',
            hintStyle: TextStyle(color: Colors.grey[600]),
            filled: true,
            fillColor: const Color(0xFF1e1e1e),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          maxLines: 5,
          enabled: !showFeedback,
        ),
        const SizedBox(height: 20),
        if (!showFeedback)
          ElevatedButton(
            onPressed: () => checkAnswer(controller.text),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00C3FF),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: const Text(
              'Verificar Código',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
      ],
    );
  }

  Widget _buildDragAndDrop(Question question) {
    // Simplificado: mostrar opciones como botones ordenables
    return Column(
      children: [
        const Text(
          '🎯 Arrastra en el orden correcto:',
          style: TextStyle(fontSize: 16, color: Colors.white70),
        ),
        const SizedBox(height: 20),
        ...question.options.asMap().entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              color: const Color(0xFF00C3FF),
              child: ListTile(
                leading: Text(
                  '${entry.key + 1}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  entry.value,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          );
        }).toList(),
        const SizedBox(height: 20),
        if (!showFeedback)
          ElevatedButton(
            onPressed: () => checkAnswer(question.options.join('\n')),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            ),
            child: const Text('Verificar Orden'),
          ),
      ],
    );
  }

  Widget _buildFeedbackWidget() {
    final question = widget.lesson.questions[currentQuestionIndex];

    return Card(
      elevation: 8,
      color: isCorrect ? Colors.green[50] : Colors.red[50],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  isCorrect ? '🎉 ¡Correcto!' : '❌ Incorrecto',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isCorrect ? Colors.green[900] : Colors.red[900],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              question.explanation,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: hearts > 0 ? nextQuestion : () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00C3FF),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  hearts > 0 ? 'Continuar' : 'Salir',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
