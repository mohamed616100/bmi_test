import 'package:bmi/widgets/buttom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bmi_calculator.dart';
import '../colors.dart';
import '../cubit/bmi_cubit.dart';
import '../widgets/counter_card.dart';
import '../widgets/gender_card.dart';
import '../widgets/height_card.dart';
import 'detiles_view.dart';
class HomeView extends StatelessWidget {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    final calculator = BmiCalculator();
    return  Scaffold(
      backgroundColor: BmIColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const SizedBox(height: 55,),
              const Text("BMI CALCULATOR", style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: BmIColors.text1
              ),),
              const SizedBox(height: 45,),
              BlocBuilder<BmiCubit, BmiState>(
                builder: (context, state) {
                  final bmi = context.read<BmiCubit>();
                  return Row(
                    children: [
                      Expanded(
                        child: CounterCard(
                          title: "Age",
                          value: state.age,
                          onIncrement: () =>
                              bmi.incrementAge(),
                          onDecrement: () =>
                              bmi.decrementAge(),
                        ),
                      ),
                      const SizedBox(width:21,),
                      Expanded(
                        child: CounterCard(
                          title: "Weight (KG)",
                          value: state.weight,
                          onIncrement: () =>
                              bmi.incrementWeight(),
                          onDecrement: () =>
                              bmi.decrementWeight(),
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 23,),
              HeightCard(),
              const SizedBox(height: 23,),
              GenderCard(),
              const SizedBox(height: 40,),
              ButtomWidget(
                  onPressed: (){
                    final cubit = context.read<BmiCubit>();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetilesView(
                          bmi:calculator.calculateBmi(
                            cubit.state.weight,
                            cubit.state.height,
                          ),
                          result: calculator.getResult(
                            calculator.calculateBmi(
                              cubit.state.weight,
                              cubit.state.height,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  text: "Calculate"
              )



            ],
          ),
        ),
      ),
    );
  }
}
