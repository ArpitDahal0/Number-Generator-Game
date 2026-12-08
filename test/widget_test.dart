import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:numbergeneratorgame/main.dart';

int numberInBox(WidgetTester tester, String key) {
  final boxText = tester.widget<Text>(
    find.descendant(of: find.byKey(Key(key)), matching: find.byType(Text)),
  );
  return int.parse(boxText.data!);
}

void main() {
  testWidgets('generates unique numbers and scores ten correct choices', (
    tester,
  ) async {
    await tester.pumpWidget(const NumberGeneratorApp());
    await tester.tap(find.text('Start Game'));
    await tester.pump();

    final usedNumbers = <int>{};
    for (var round = 1; round <= 10; round++) {
      final leftNumber = numberInBox(tester, 'leftNumber');
      final rightNumber = numberInBox(tester, 'rightNumber');

      expect(usedNumbers.add(leftNumber), isTrue);
      expect(usedNumbers.add(rightNumber), isTrue);

      await tester.tap(
        find.byKey(
          Key(leftNumber > rightNumber ? 'leftNumber' : 'rightNumber'),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
    }

    await tester.pumpAndSettle();
    expect(find.text('Correct: 10'), findsOneWidget);
    expect(find.text('Incorrect: 0'), findsOneWidget);
    expect(find.text('You Win!'), findsOneWidget);
    expect(find.text('Play Again'), findsOneWidget);
    expect(usedNumbers, hasLength(20));
  });

  testWidgets('a round that reaches zero is counted as incorrect', (
    tester,
  ) async {
    await tester.pumpWidget(const NumberGeneratorApp());
    await tester.tap(find.text('Start Game'));
    await tester.pump();

    for (var second = 0; second < 10; second++) {
      await tester.pump(const Duration(seconds: 1));
    }

    expect(find.text('Round 2/10'), findsOneWidget);
    expect(find.text('Correct: 0'), findsOneWidget);
    expect(find.text('Incorrect: 1'), findsOneWidget);
    expect(find.text('Time: 10 seconds'), findsOneWidget);
  });

  testWidgets('Play Again starts a new game with reset scores', (tester) async {
    await tester.pumpWidget(const NumberGeneratorApp());
    await tester.tap(find.text('Start Game'));
    await tester.pump();

    for (var round = 1; round <= 10; round++) {
      final leftNumber = numberInBox(tester, 'leftNumber');
      final rightNumber = numberInBox(tester, 'rightNumber');
      await tester.tap(
        find.byKey(
          Key(leftNumber > rightNumber ? 'leftNumber' : 'rightNumber'),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
    }

    await tester.pumpAndSettle();
    await tester.tap(find.text('Play Again'));
    await tester.pumpAndSettle();

    expect(find.text('Round 1/10'), findsOneWidget);
    expect(find.text('Correct: 0'), findsOneWidget);
    expect(find.text('Incorrect: 0'), findsOneWidget);
    expect(find.text('Time: 10 seconds'), findsOneWidget);
  });
}
