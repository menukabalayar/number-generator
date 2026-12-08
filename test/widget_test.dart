import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:numbergenerator/app.dart';

void main() {
  testWidgets('quiz renders and resets', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Random Number Quiz'), findsOneWidget);
    expect(find.text('Result'), findsOneWidget);
    expect(find.text('Correct: 1'), findsOneWidget);
    expect(find.text('Incorrect: 1'), findsOneWidget);

    await tester.ensureVisible(find.byType(ElevatedButton).first);
    await tester.tap(find.byType(ElevatedButton).first);
    await tester.pump();

    await tester.ensureVisible(find.text('Reset'));
    await tester.tap(find.text('Reset'));
    await tester.pump();

    expect(find.text('Correct: 0'), findsOneWidget);
    expect(find.text('Incorrect: 0'), findsOneWidget);
  });
}
