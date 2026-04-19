import 'package:flutter_bloc/flutter_bloc.dart';

import '../bmi_calculator.dart';
enum Gender { male, female }
class BmiState {
  final int age;
  final int weight;
  final double height;
  final Gender gender;



  BmiState({required this.age, required this.weight, required this.height,  required this.gender,});

  BmiState copyWith({int? age, int? weight, double? height, Gender? gender}) {
    return BmiState(
      gender: gender ?? this.gender,
      height: height ?? this.height,
      age: age ?? this.age,
      weight: weight ?? this.weight,
    );
  }
}

class BmiCubit extends Cubit<BmiState> {
  final BmiCalculator calculator;

  BmiCubit(this.calculator)
      : super(BmiState(age: 15, weight: 50, height: 150, gender: Gender.male));

  void incrementAge() {
    if (state.age < 120) {
      emit(state.copyWith(age: state.age + 1));
    }
  }

  void decrementAge() {
    if (state.age > 1) {
      emit(state.copyWith(age: state.age - 1));
    }
  }

  void incrementWeight() {
    if (state.weight < 300) {
      emit(state.copyWith(weight: state.weight + 1));
    }
  }

  void decrementWeight() {
    if (state.weight > 1) {
      emit(state.copyWith(weight: state.weight - 1));
    }
  }

  void changeHeight(double value) {
    emit(state.copyWith(height: value));
  }

  void changeGender(Gender gender) {
    emit(state.copyWith(gender: gender));
  }
}
