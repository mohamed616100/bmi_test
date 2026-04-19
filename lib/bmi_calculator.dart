class BmiCalculator {
  double calculateBmi(int weight, double height) {
    return weight / ((height / 100) * (height / 100));
  }

  String getResult(double bmi) {
    if (bmi < 18.5) return "UNDERWEIGHT";
    if (bmi < 25) return "NORMAL BMI";
    if (bmi < 30) return "OVERWEIGHT";
    return "OBESITY";
  }
}