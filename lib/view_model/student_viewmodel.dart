import 'package:bloc_state_management/model/student_model.dart';
import 'package:bloc_state_management/view_model/student_event.dart';
import 'package:bloc_state_management/view_model/student_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

// BLOC = the middle man that holds the business logic.
// Bloc<StudentEvent, StudentState> = RECEIVES StudentEvent, GIVES BACK StudentState.
class StudentViewModel extends Bloc<StudentEvent, StudentState> {
  StudentViewModel() : super(StudentState()) {
    on<AddStudentEvent>(_onAddStudent);
    on<DeleteStudentEvent>(_onDeleteStudent);
  }

  final _uuid = const Uuid();

  // event = data sent from the UI, emit = sends a new state to the UI.
  Future<void> _onAddStudent(
    AddStudentEvent event,
    Emitter<StudentState> emit,
  ) async {
    // 1. Tell the UI we are saving -> button shows the spinner.
    emit(state.copyWith(isLoading: true));

    // Pretend to save to a server (there is no real API yet).
    await Future<void>.delayed(const Duration(seconds: 2));

    final student = Student(
      // v4() = a random UUID; a new one every time it is called.
      studentId: _uuid.v4(),
      name: event.name,
      age: event.age,
      course: event.course,
    );

    // 2. Send a NEW list (old students + the new one) and stop loading.
    emit(
      state.copyWith(students: [...state.students, student], isLoading: false),
    );
  }

  void _onDeleteStudent(DeleteStudentEvent event, Emitter<StudentState> emit) {
    // Keep every student except the one whose id matches (also a new list).
    emit(
      state.copyWith(
        students: state.students
            .where((s) => s.studentId != event.studentId)
            .toList(),
      ),
    );
  }
}
