// EVENT = "what the user did" (the INPUT of the Bloc).
// The UI only says WHAT happened; it does not know HOW it is handled.

// sealed: every event must be declared in this file,
// so the Bloc knows all possible events.
sealed class StudentEvent {}

// Event 1: user pressed "Add Student". Carries the form data to the Bloc.
class AddStudentEvent extends StudentEvent {
  AddStudentEvent({
    required this.name,
    required this.age,
    required this.course,
  });

  final String name;
  final int age;
  final String course;
}

// Event 2: user pressed the delete icon. The id is enough to find the student.
class DeleteStudentEvent extends StudentEvent {
  DeleteStudentEvent({required this.studentId});

  final String studentId;
}
