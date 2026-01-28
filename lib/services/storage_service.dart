import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_profile.dart';
import '../models/expense.dart';
import '../models/quiz_question.dart';
import '../models/fact.dart';

class StorageService {
  static const String userBoxName = 'userBox';
  static const String expenseBoxName = 'expenseBox';

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register Adapters
    Hive.registerAdapter(UserProfileAdapter());
    Hive.registerAdapter(ExpenseAdapter());
    Hive.registerAdapter(QuizQuestionAdapter());
    Hive.registerAdapter(FactAdapter());

    // Open Boxes
    await Hive.openBox<UserProfile>(userBoxName);
    await Hive.openBox<Expense>(expenseBoxName);
  }

  static Box<UserProfile> getUserBox() => Hive.box<UserProfile>(userBoxName);
  static Box<Expense> getExpenseBox() => Hive.box<Expense>(expenseBoxName);
}
