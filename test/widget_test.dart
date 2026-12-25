import 'package:assignmentfortestline/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // HTTP requests fail in widget tests, so this uses the bundled quiz.
  testWidgets('Shows the sample quiz when the API is down', (tester) async {
    await tester.pumpWidget(const QuizApp());
    await tester.tap(find.text('Start Quiz'));
    await tester.runAsync(() async {
      await tester.pump();
      await Future<void>.delayed(const Duration(milliseconds: 500));
    });
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 10'), findsOneWidget);
    await tester.tap(find.text('Dart'));
    await tester.pumpAndSettle();
    expect(find.text('Question 2 of 10'), findsOneWidget);
  });
}
