import 'package:flutter_advisor/application/pages/advice/widgets/advice_fields.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_advisor/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  group('end-to-end-test', () {
    testWidgets('test on custom button, verify advice will be loaded', (
      widgetTester,
    ) async {
      app.main();

      await widgetTester.pumpAndSettle();

      expect(find.text('Your advice is loading for you!'), findsOneWidget);

      final customButtonFinder = find.text('Get Advice');
      await widgetTester.tap(customButtonFinder);
      await widgetTester.pumpAndSettle();

      expect(find.byType(AdviceFields), findsOneWidget);
      expect(find.textContaining('"'), findsOneWidget);
      expect(find.textContaining('"'), findsOneWidget);
    });
  });
}
