import 'package:bloc_state_management/view_model/artihemtic_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

//State :CUBIT ->function based , Business logic BLoC -> bloc -> event based
class ArithmeticViewmodel extends Cubit<ArithmeticState> {
  ArithmeticViewmodel() : super(ArithmeticState());
  // result : null
  // error : null

  void add(double first, double second) {
    emit(ArithmeticState(result: first + second));
    // emit : new state farkaune -> josle bolako cha
  }

  void sub(double first, double second) {
    emit(ArithmeticState(result: first - second));
  }

  void divide(double first, double second) {
    if (second == 0) {
      emit(ArithmeticState(error: 'Cannot divide by zero'));
    } else {
      emit(ArithmeticState(result: first / second));
    }
  }

  void mult(double first, double second) {
    emit(ArithmeticState(result: first * second));
  }
}
