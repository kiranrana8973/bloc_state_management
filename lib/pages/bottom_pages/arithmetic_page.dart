import 'package:bloc_state_management/widgets/my_operation_button.dart';
import 'package:bloc_state_management/widgets/my_textfield.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatelessWidget {
  ArithmeticPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final _firstNumberController = TextEditingController();
  final _secondNumberController = TextEditingController();

  bool _isValid() => _formKey.currentState!.validate();

  @override
  Widget build(BuildContext context) {
    const String? result = null;

    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MyTextField(
                controller: _firstNumberController,
                labelText: 'First number',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.-]')),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'First number is required';
                  }
                  if (double.tryParse(v.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              MyTextField(
                controller: _secondNumberController,
                labelText: 'Second number',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.-]')),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Second number is required';
                  }
                  if (double.tryParse(v.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  MyOperationButton(
                    symbol: '+',
                    onPressed: () {
                      if (!_isValid()) return;
                    },
                  ),
                  MyOperationButton(
                    symbol: '−',
                    onPressed: () {
                      if (!_isValid()) return;
                    },
                  ),
                  MyOperationButton(
                    symbol: '×',
                    onPressed: () {
                      if (!_isValid()) return;
                    },
                  ),
                  MyOperationButton(
                    symbol: '÷',
                    onPressed: () {
                      if (!_isValid()) return;
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (result != null)
                Text(
                  result,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
