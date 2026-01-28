import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/content_provider.dart';
import '../../widgets/glass_card.dart';

class FactBankScreen extends ConsumerWidget {
  const FactBankScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final facts = ref.watch(factProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('FACT BANK')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: facts.length,
        itemBuilder: (context, index) {
          final fact = facts[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.lightbulb, color: Colors.yellow),
                      const SizedBox(width: 8),
                      Text(
                        fact.title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.cyan),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(fact.content),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Chip(
                      label: Text(fact.category, style: const TextStyle(fontSize: 10)),
                      backgroundColor: Colors.white10,
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
