import 'package:bloc_state_management/model/student_model.dart';
import 'package:bloc_state_management/widgets/my_loading_button.dart';
import 'package:bloc_state_management/widgets/my_textfield.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatelessWidget {
  StudentDetailsPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  final _selectedCourse = ValueNotifier<String?>(null);

  final List<Student> _students = [];

  static const _courses = [
    'Flutter Development',
    'Web Development',
    'Data Science',
    'Machine Learning',
  ];

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.reset();
    _nameController.clear();
    _ageController.clear();
    _selectedCourse.value = null;
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Student Details (${_students.length})')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    MyTextField(
                      controller: _nameController,
                      labelText: 'Name',
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Name is required'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    MyTextField(
                      controller: _ageController,
                      labelText: 'Age',
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Age is required';
                        }
                        final age = int.tryParse(v.trim());
                        if (age == null) return 'Enter a valid age';
                        if (age < 1) return 'Age must be 1 or more';
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: 'Course',
                      ),
                      items: _courses
                          .map(
                            (c) => DropdownMenuItem(value: c, child: Text(c)),
                          )
                          .toList(),
                      onChanged: (v) => _selectedCourse.value = v,
                      validator: (v) => v == null ? 'Course is required' : null,
                    ),
                    const SizedBox(height: 16),
                    MyLoadingButton(
                      text: 'Add Student',
                      icon: Icons.person_add,
                      isLoading: false,
                      onPressed: () => _submit(context),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),
            _students.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('No students yet'),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _students.length,
                    itemBuilder: (context, index) {
                      final s = _students[index];
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text(s.name[0].toUpperCase()),
                        ),
                        title: Text(s.name),
                        subtitle: Text('ID ${s.studentId}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () {},
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
