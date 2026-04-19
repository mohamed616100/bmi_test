import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bmi/widgets/counter_card.dart';

void main() {
  testWidgets("CounterCard shows value", (tester) async {
    //  Arrange
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CounterCard(
            title: "Age",
            value: 25,
            onIncrement: () {},
            onDecrement: () {},
          ),
        ),
      ),
    );

    //  Act
    final valueFinder = find.text("25");

    //  Assert
    expect(valueFinder, findsOneWidget);
  });
}