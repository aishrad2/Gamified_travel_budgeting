import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/quiz_question.dart';
import '../models/fact.dart';
import '../data/mock_data.dart';

final quizProvider = Provider<List<QuizQuestion>>((ref) {
  return hkQuizzes;
});

final factProvider = Provider<List<Fact>>((ref) {
  return hkFacts;
});
