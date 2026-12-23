import 'package:bloc_state_management/widgets/my_button.dart';
import 'package:bloc_state_management/widgets/my_outlined_button.dart';
import 'package:bloc_state_management/widgets/my_textfield.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _formKey = GlobalKey<FormState>();
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();

  final double? _interest = null;
  final double? _totalAmount = null;

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
  }

  void _reset() {
    _formKey.currentState!.reset();
    _principalController.clear();
    _rateController.clear();
    _timeController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Interest')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MyTextField(
                controller: _principalController,
                labelText: 'Principal (P)',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Principal is required';
                  }
                  final number = double.tryParse(v.trim());
                  if (number == null) return 'Enter a valid number';
                  if (number <= 0) return 'Principal must be greater than 0';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              MyTextField(
                controller: _rateController,
                labelText: 'Rate per year in % (R)',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Rate is required';
                  final number = double.tryParse(v.trim());
                  if (number == null) return 'Enter a valid number';
                  if (number <= 0) return 'Rate must be greater than 0';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              MyTextField(
                controller: _timeController,
                labelText: 'Time in years (T)',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Time is required';
                  final number = double.tryParse(v.trim());
                  if (number == null) return 'Enter a valid number';
                  if (number <= 0) return 'Time must be greater than 0';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              MyButton(text: 'Calculate', onPressed: _calculate),
              const SizedBox(height: 8),
              MyOutlinedButton(text: 'Reset', onPressed: _reset),
              const SizedBox(height: 24),
              if (_interest != null && _totalAmount != null)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          'Simple Interest: ${_interest.toStringAsFixed(2)}',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Total Amount: ${_totalAmount.toStringAsFixed(2)}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
