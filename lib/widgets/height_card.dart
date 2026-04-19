import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../colors.dart';
import '../cubit/bmi_cubit.dart';
class HeightCard extends StatelessWidget {
  const HeightCard({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BmiCubit, BmiState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: BmIColors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(
                "Height (CM)",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: BmIColors.text1,
                ),
              ),

              SizedBox(height: 10),

              Text(
                state.height.toInt().toString(),
                style: TextStyle(
                  fontSize: 58,
                  fontWeight: FontWeight.bold,
                  color: BmIColors.text2,
                ),
              ),

              Slider(
                value: state.height,
                min: 50,
                max: 300,
                activeColor: BmIColors.text2,
                inactiveColor: Colors.grey,
                onChanged: (value) {
                  context.read<BmiCubit>().changeHeight(value);
                },
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("50 cm",style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: BmIColors.text1,
                  ),),
                  Text("300 cm",style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: BmIColors.text1,
                  ),),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}