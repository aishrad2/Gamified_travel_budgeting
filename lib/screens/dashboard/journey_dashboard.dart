import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/user_provider.dart';
import '../../providers/content_provider.dart';
import '../quiz/quiz_screen.dart';

class JourneyDashboard extends ConsumerWidget {
  const JourneyDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);
    final quizzes = ref.watch(quizProvider);

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      itemCount: quizzes.length,
      itemBuilder: (context, index) {
        final quiz = quizzes[index];
        final isCompleted = user?.completedQuests.contains(quiz.id) ?? false;
        final isLocked = index > (user?.completedQuests.length ?? 0);

        // Alternating alignment for Duolingo style
        final alignment = index % 2 == 0 ? Alignment.centerLeft : Alignment.centerRight;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Align(
            alignment: alignment,
            child: GestureDetector(
              onTap: isLocked ? null : () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => QuizScreen(quiz: quiz))
                );
              },
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: isLocked ? Colors.grey[800] : (isCompleted ? Colors.green : Colors.cyan),
                      shape: BoxShape.circle,
                      boxShadow: [
                        if (!isLocked) BoxShadow(
                          color: Colors.cyan.withOpacity(0.5),
                          blurRadius: 10,
                          spreadRadius: 2,
                        )
                      ],
                    ),
                    child: Icon(
                      isLocked ? Icons.lock : (isCompleted ? Icons.check : Icons.play_arrow),
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Level ${index + 1}',
                    style: TextStyle(
                      color: isLocked ? Colors.grey : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
