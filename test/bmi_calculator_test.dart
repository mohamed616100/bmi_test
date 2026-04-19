import 'package:bmi/bmi_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BmiCalculator calculator;

  setUp(() {
    calculator = BmiCalculator();
  });

  test("calculateBmi returns correct value", () {
    //  Arrange
    int weight = 70;
    double height = 170;

    //  Act
    double result = calculator.calculateBmi(weight, height);

    //  Assert
    expect(result, closeTo(24.2, 0.1));
  });

  test("getResult returns NORMAL BMI", () {
    //  Arrange
    double bmi = 22;

    //  Act
    String result = calculator.getResult(bmi);

    // Assert
    expect(result, "NORMAL BMI");
  });

  test("getResult returns UNDERWEIGHT", () {
    //  Arrange
    double bmi = 17;

    //  Act
    String result = calculator.getResult(bmi);

    //  Assert
    expect(result, "UNDERWEIGHT");
  });

  test("getResult returns OVERWEIGHT", () {
    //  Arrange
    double bmi = 27;

    //  Act
    String result = calculator.getResult(bmi);

    //  Assert
    expect(result, "OVERWEIGHT");
  });

  test("getResult returns OBESITY", () {
    //  Arrange
    double bmi = 32;

    //  Act
    String result = calculator.getResult(bmi);

    //  Assert
    expect(result, "OBESITY");
  });
}