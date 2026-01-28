import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/user_provider.dart';
import '../../widgets/glass_card.dart';
import 'fact_bank_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);

    if (user == null) return const Center(child: Text('No User Profile'));

    String getLevelName(int level) {
      if (level <= 5) return 'Tourist';
      if (level <= 15) return 'Exchanger';
      return 'Local';
    }

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.cyan,
            child: Icon(Icons.person, size: 60, color: Colors.black),
          ),
          const SizedBox(height: 16),
          Text(
            user.name.toUpperCase(),
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 2),
          ),
          Text(
            getLevelName(user.level),
            style: const TextStyle(color: Colors.pink, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          GlassCard(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('LEVEL ${user.level}'),
                    Text('${user.xp} / ${user.level * 100} XP'),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: user.xp / (user.level * 100),
                  backgroundColor: Colors.grey[800],
                  color: Colors.cyan,
                  minHeight: 10,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                _buildStatCard('Quests', '${user.completedQuests.length}', Icons.quiz),
                _buildStatCard('Destination', user.destination, Icons.flight_land),
                _buildStatCard('Currency', user.homeCurrency, Icons.attach_money),
                _buildStatCard('Rate', '${user.exchangeRate}', Icons.swap_horiz),
                GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const FactBankScreen())
                  ),
                  child: _buildStatCard('Fact Bank', 'View Tips', Icons.lightbulb),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return GlassCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.cyan, size: 30),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
