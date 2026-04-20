import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/ab_test_provider.dart';
import '../../../core/analytics/analytics_service.dart';

class AddExpenseScreen extends ConsumerStatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  ConsumerState<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends ConsumerState<AddExpenseScreen> {
  final _amountController = TextEditingController();
  String _selectedCategory = 'Comida';
  final List<String> _categories = ['Comida', 'Transporte', 'Entretenimiento', 'Hogar', 'Otros'];

  @override
  void initState() {
    super.initState();
    // Log exposure to AB Test
    final variant = ref.read(abTestProvider);
    ref.read(analyticsServiceProvider).logABTestExposure(
      experimentId: 'expense_form_nudge',
      variant: variant.name,
    );
  }

  @override
  Widget build(BuildContext context) {
    final variant = ref.watch(abTestProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Nuevo Gasto"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (variant == ExpenseFormVariant.positiveNudge)
              _buildPositiveNudge(),
            
            const SizedBox(height: 32),
            Text(
              "¿Cuánto gastaste?",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _amountController,
              decoration: InputDecoration(
                prefixText: "\$ ",
                hintText: "0.00",
                textStyle: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                border: InputBorder.none,
              ),
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              keyboardType: TextInputType.number,
              autofocus: true,
            ),
            const SizedBox(height: 48),
            Text(
              "Categoría",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _categories.map((cat) => _buildCategoryChip(cat)).toList(),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _saveExpense,
              child: const Text("Guardar Gasto"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPositiveNudge() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Text("🌟", style: TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              "¡Cada peso guardado te acerca a tu meta de ahorro del mes!",
              style: TextStyle(color: Colors.green, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    final isSelected = _selectedCategory == category;
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = category),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).primaryColor : Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          category,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  void _saveExpense() {
    final amount = double.tryParse(_amountController.text) ?? 0;
    if (amount > 0) {
      ref.read(analyticsServiceProvider).logExpenseAdded(
        category: _selectedCategory,
        amount: amount,
        isRecurring: false,
      );
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("¡Gasto guardado con éxito!"), backgroundColor: Colors.green),
      );
    }
  }
}
