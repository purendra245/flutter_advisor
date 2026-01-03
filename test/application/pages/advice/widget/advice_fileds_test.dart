import 'package:flutter/material.dart';
import 'package:flutter_advisor/application/pages/advice/widgets/advice_fields.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget widgetUnderTest({required String advice}) {
    return MaterialApp(home: AdviceFields(advice: advice));
  }

  group('advice field', () {
    group('should display correctly', () {
      testWidgets('when a short text is given', (widgetTester) async {
        const adviceText = 'Always test your code';
        await widgetTester.pumpWidget(widgetUnderTest(advice: adviceText));
        await widgetTester.pumpAndSettle();
        // final adviceFiledFinger = find.textContaining('Always test your code'); or
        final adviceFiledFinger = find.text('''"$adviceText"''');

        expect(adviceFiledFinger, findsOneWidget);
      });
      testWidgets('when a long text is given', (widgetTester) async {
        const adviceText =
            'Always test your code to ensure reliability and maintainability. '
            'Writing tests helps catch bugs early, improves code quality, '
            'and provides documentation for future reference. '
            'Incorporate unit tests, integration tests, and end-to-end tests '
            'into your development workflow to achieve the best results.';
        await widgetTester.pumpWidget(widgetUnderTest(advice: adviceText));
        await widgetTester.pumpAndSettle();
        // final adviceFiledFinger = find.textContaining('Always test your code'); or
        final adviceFiledFinder = find.byType(AdviceFields);

        expect(adviceFiledFinder, findsOneWidget);
      });
      testWidgets('when no text is given', (widgetTester) async {
        const adviceText = '';

        await widgetTester.pumpWidget(widgetUnderTest(advice: adviceText));
        await widgetTester.pumpAndSettle();

        final adviceFieldFinder = find.text(AdviceFields.emptyAdviceText);
        final adviceFieldText = widgetTester
            .widget<AdviceFields>(find.byType(AdviceFields))
            .advice;

        expect(adviceFieldFinder, findsOneWidget);
        expect(adviceFieldText, '');
      });
    });
  });
}
