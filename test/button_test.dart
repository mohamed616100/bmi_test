import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bmi/widgets/buttom_widget.dart';

void main() {
  testWidgets("Button displays text correctly", (tester) async {
    // 🔹 Arrange
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ButtomWidget(
            onPressed: () {},
            text: "Calculate",
          ),
        ),
      ),
    );

    //  Act
    final textFinder = find.text("Calculate");

    //  Assert
    expect(textFinder, findsOneWidget);
  });

  testWidgets("Button triggers onPressed", (tester) async {
    //  Arrange
    bool pressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ButtomWidget(
            onPressed: () {
              pressed = true;
            },
            text: "Test",
          ),
        ),
      ),
    );

    //  Act
    await tester.tap(find.byType(ButtomWidget));
    await tester.pump();

    //  Assert
    expect(pressed, true);
  });
}