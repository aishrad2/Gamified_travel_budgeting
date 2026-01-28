import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/user_profile.dart';
import '../../providers/user_provider.dart';
import '../../widgets/glass_card.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _nameController = TextEditingController();
  final _destinationController = TextEditingController(text: 'Hong Kong');
  final _currencyController = TextEditingController(text: 'USD');
  final _rateController = TextEditingController(text: '7.8');

  int _currentStep = 0;

  void _next() {
    if (_currentStep < 3) {
      setState(() => _currentStep++);
    } else {
      _finish();
    }
  }

  void _finish() {
    final user = UserProfile(
      name: _nameController.text,
      destination: _destinationController.text,
      homeCurrency: _currencyController.text,
      exchangeRate: double.tryParse(_rateController.text) ?? 1.0,
      onboardingCompleted: true,
    );
    ref.read(userProvider.notifier).setUser(user);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        alignment: Alignment.center,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'PRE-FLIGHT CHECK',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00FFFF),
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 40),
              GlassCard(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _buildStepContent(),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(_currentStep == 3 ? 'TOUCHDOWN' : 'NEXT'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return Column(
          key: const ValueKey(0),
          children: [
            const Text('What is your name, Traveler?'),
            TextField(controller: _nameController, decoration: const InputDecoration(hintText: 'Name')),
          ],
        );
      case 1:
        return Column(
          key: const ValueKey(1),
          children: [
            const Text('Where are you heading?'),
            TextField(controller: _destinationController, decoration: const InputDecoration(hintText: 'Destination')),
          ],
        );
      case 2:
        return Column(
          key: const ValueKey(2),
          children: [
            const Text('Your Home Currency?'),
            TextField(controller: _currencyController, decoration: const InputDecoration(hintText: 'e.g. USD')),
          ],
        );
      case 3:
        return Column(
          key: const ValueKey(3),
          children: [
            const Text('Set Manual Exchange Rate'),
            const Text('(e.g. 1 USD = ? HKD)', style: TextStyle(fontSize: 12, color: Colors.grey)),
            TextField(
              controller: _rateController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(hintText: '7.8'),
            ),
          ],
        );
      default:
        return const SizedBox();
    }
  }
}
