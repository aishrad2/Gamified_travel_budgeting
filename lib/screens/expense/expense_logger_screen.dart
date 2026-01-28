import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../models/expense.dart';
import '../../providers/expense_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/glass_card.dart';

class ExpenseLoggerScreen extends ConsumerStatefulWidget {
  const ExpenseLoggerScreen({super.key});

  @override
  ConsumerState<ExpenseLoggerScreen> createState() => _ExpenseLoggerScreenState();
}

class _ExpenseLoggerScreenState extends ConsumerState<ExpenseLoggerScreen> {
  final _amountController = TextEditingController();
  final _descController = TextEditingController();
  String _category = 'Essentials';
  final List<String> _categories = ['Essentials', 'Social/Food', 'Travel', 'University'];

  double _convertedAmount = 0.0;

  @override
  void initState() {
    super.initState();
    _amountController.addListener(_updateConversion);
  }

  void _updateConversion() {
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    final rate = ref.read(userProvider)?.exchangeRate ?? 1.0;
    setState(() {
      _convertedAmount = amount / rate;
    });
  }

  void _saveExpense() {
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    if (amount <= 0) return;

    final user = ref.read(userProvider);
    final expense = Expense(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amountLocal: amount,
      amountHome: _convertedAmount,
      category: _category,
      timestamp: DateTime.now(),
      description: _descController.text,
    );

    ref.read(expensesProvider.notifier).addExpense(expense);

    _amountController.clear();
    _descController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Logged! +10 XP earned')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final expenses = ref.watch(expensesProvider);
    final user = ref.watch(userProvider);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            GlassCard(
              child: Column(
                children: [
                  const Text('LOG EXPENSE', style: TextStyle(fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Amount (${user?.destination == 'Hong Kong' ? 'HKD' : 'Local'})',
                          ),
                        ),
                      ),
                      const Icon(Icons.compare_arrows),
                      Expanded(
                        child: Text(
                          '${_convertedAmount.toStringAsFixed(2)} ${user?.homeCurrency}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 18, color: Colors.cyan),
                        ),
                      ),
                    ],
                  ),
                  TextField(
                    controller: _descController,
                    decoration: const InputDecoration(labelText: 'Description (e.g. Lemon Tea)'),
                  ),
                  DropdownButtonFormField<String>(
                    value: _category,
                    items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                    onChanged: (val) => setState(() => _category = val!),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _saveExpense,
                    child: const Text('LOG IT'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: expenses.length,
                itemBuilder: (context, index) {
                  final e = expenses[expenses.length - 1 - index];
                  return Card(
                    child: ListTile(
                      title: Text(e.description.isEmpty ? e.category : e.description),
                      subtitle: Text(DateFormat('MMM dd, HH:mm').format(e.timestamp)),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('\$${e.amountLocal.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text('\$${e.amountHome.toStringAsFixed(2)} ${user?.homeCurrency}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descController.dispose();
    super.dispose();
  }
}
