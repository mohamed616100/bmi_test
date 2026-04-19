import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../colors.dart';
import '../cubit/bmi_cubit.dart';

class GenderCard extends StatelessWidget {
  const GenderCard({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BmiCubit, BmiState>(
      builder: (context, state) {
        final bmi = context.read<BmiCubit>();

        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: BmIColors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(
                "Gender",
                style: TextStyle(
                  fontSize: 18,
                  color: BmIColors.text1,
                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Male",
                    style: TextStyle(
                      color: state.gender == Gender.male
                          ? BmIColors.text2
                          : BmIColors.text1,
                    ),
                  ),
                  SizedBox(width: 18),
                  GestureDetector(
                    onTap: () {
                      if (state.gender == Gender.male) {
                        bmi.changeGender(Gender.female);
                      } else {
                        bmi.changeGender(Gender.male);
                      }
                    },
                    child: Container(
                      width: 135,
                      height: 41,
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: BmIColors.background,
                        borderRadius: BorderRadius.circular(63),
                      ),
                      child: Stack(
                        children: [
                          AnimatedAlign(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            alignment: state.gender == Gender.male
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            child: Container(
                              width: 35,
                              height: 35,
                              decoration: BoxDecoration(
                                color: BmIColors.text2,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 18),
                  Text(
                    "Female",
                    style: TextStyle(
                      color: state.gender == Gender.female
                          ? BmIColors.text2
                          : BmIColors.text1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
