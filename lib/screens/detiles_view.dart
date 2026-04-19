import 'package:flutter/material.dart';
import '../colors.dart';
import '../widgets/buttom_widget.dart';
class DetilesView extends StatelessWidget {
  const DetilesView({super.key, required this.bmi, required this.result});
  final double bmi;
  final String result;
  @override
  Widget build(BuildContext context) {
    final intPart = bmi.toInt();
    final decimalPart =
    ((bmi * 100) % 100).toInt().toString().padLeft(2, '0');
    return Scaffold(
      backgroundColor: BmIColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const SizedBox(height: 55),
              const Text(
                "BMI CALCULATOR",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: BmIColors.text1,
                ),
              ),
              const SizedBox(height: 67),
              const Text(
                "Body Mass Index",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w400,
                  color: BmIColors.text1,
                ),
              ), const SizedBox(height: 42),
          Container(
            padding: const EdgeInsets.only(
              top: 50,
              bottom: 26,
            ),
            decoration: BoxDecoration(
              color: BmIColors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "BMI Results",
                  style: TextStyle(
                    fontSize: 33,
                    fontWeight: FontWeight.w400,
                    color: BmIColors.text1,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "$intPart",
                      style: const TextStyle(
                        fontSize: 140,
                        fontWeight: FontWeight.bold,
                        color: BmIColors.text2,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 35),
                      child: Text(
                        ".$decimalPart",
                        style: const TextStyle(
                          fontSize: 40,
                          color: BmIColors.text2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                Text(
                  result,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: BmIColors.text1,
                  ),
                ),

                const SizedBox(height: 18),
                const Text(
                  "Underweight: BMI less than 18.5\n"
                      "Normal weight: BMI 18.5 to 24.9\n"
                      "Overweight: BMI 25 to 29.9\n"
                      "Obesity: 30 to 40",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.6,
                    color: BmIColors.text1,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
              const SizedBox(height: 50),
              ButtomWidget(
                onPressed: () {
                  Navigator.pop(context);
                },
                text: "Save the results",
              )

            ],
          ),
        ),
      ),
    );
  }
}
