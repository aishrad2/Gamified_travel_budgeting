import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/quiz_question.dart';
import '../../providers/user_provider.dart';
import '../../widgets/glass_card.dart';

class QuizScreen extends ConsumerStatefulWidget {
  final QuizQuestion quiz;
  const QuizScreen({super.key, required this.quiz});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int? _selectedAnswer;
  bool _showTip = false;

  void _checkAnswer(int index) {
    setState(() {
      _selectedAnswer = index;
      _showTip = true;
    });

    if (index == widget.quiz.answerIndex) {
      ref.read(userProvider.notifier).completeQuest(widget.quiz.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FLIGHT ACADEMY')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassCard(
              child: Text(
                widget.quiz.question,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 30),
            ...List.generate(widget.quiz.options.length, (index) {
              final option = widget.quiz.options[index];
              final isCorrect = index == widget.quiz.answerIndex;
              final isSelected = index == _selectedAnswer;

              Color btnColor = Colors.white.withOpacity(0.1);
              if (_showTip) {
                if (isCorrect) btnColor = Colors.green.withOpacity(0.3);
                else if (isSelected) btnColor = Colors.red.withOpacity(0.3);
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  onPressed: _showTip ? null : () => _checkAnswer(index),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: btnColor,
                    foregroundColor: Colors.white,
                    side: isSelected ? const BorderSide(color: Colors.cyan) : null,
                  ),
                  child: Text(option),
                ),
              );
            }),
            if (_showTip) ...[
              const SizedBox(height: 20),
              GlassCard(
                child: Column(
                  children: [
                    Text(
                      _selectedAnswer == widget.quiz.answerIndex ? 'CORRECT!' : 'NOT QUITE...',
                      style: TextStyle(
                        color: _selectedAnswer == widget.quiz.answerIndex ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(widget.quiz.proTip, textAlign: TextAlign.center),
                  ],
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('CONTINUE JOURNEY'),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
