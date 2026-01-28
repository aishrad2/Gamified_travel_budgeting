import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_profile.dart';
import '../services/storage_service.dart';

class UserNotifier extends StateNotifier<UserProfile?> {
  UserNotifier() : super(StorageService.getUserBox().get('profile'));

  void setUser(UserProfile user) {
    state = user;
    _save();
  }

  void updateXP(int gainedXP) {
    if (state == null) return;

    int newXP = state!.xp + gainedXP;
    int currentLevel = state!.level;

    // Logic: 100 then 200 then 300...
    // Level 1: 0-99 XP
    // Level 2: 100-299 XP (needs 200 more for Level 3)
    // Actually user said: "scale, 100 then 200..."
    // Let's assume Level N requires N*100 XP to get to N+1?
    // Or Level 1 -> 2 needs 100. Level 2 -> 3 needs 200.

    while (newXP >= (currentLevel * 100)) {
      newXP -= (currentLevel * 100);
      currentLevel++;
    }

    state = state!.copyWith(xp: newXP, level: currentLevel);
    _save();
  }

  void completeQuest(String questId) {
    if (state == null) return;
    if (!state!.completedQuests.contains(questId)) {
      state = state!.copyWith(
        completedQuests: [...state!.completedQuests, questId],
      );
      updateXP(50); // Standard quest reward
      _save();
    }
  }

  void _save() {
    if (state != null) {
      StorageService.getUserBox().put('profile', state!);
    }
  }
}

final userProvider = StateNotifierProvider<UserNotifier, UserProfile?>((ref) {
  return UserNotifier();
});
