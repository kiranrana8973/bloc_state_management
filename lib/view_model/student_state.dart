import 'package:bloc_state_management/model/student_model.dart';

// STATE = "what the UI should show" (the OUTPUT of the Bloc).
// The UI no longer keeps the list; it draws whatever the latest state holds.
class StudentState {
  StudentState({this.students = const [], this.isLoading = false});

  // All students added so far -> shown in the list and counted in the AppBar.
  final List<Student> students;

  // true while a student is being saved -> button shows "Saving...".
  final bool isLoading;

  // copyWith: make a NEW state, changing only some values and keeping the rest.
  // Never edit a state in place: the UI rebuilds only for a new state object.
  StudentState copyWith({List<Student>? students, bool? isLoading}) {
    return StudentState(
      students: students ?? this.students,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
