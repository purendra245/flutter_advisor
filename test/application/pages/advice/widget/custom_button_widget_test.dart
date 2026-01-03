import 'package:flutter/material.dart';
import 'package:flutter_advisor/application/pages/advice/widgets/custom_button.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

abstract class OnCustomButtonTap {
  void onTap();
}

class MockOnCustomButtonTap extends Mock implements OnCustomButtonTap {}

void main() {
  Widget widgetUnderMethod({void Function()? callback}) {
    return MaterialApp(
      home: Scaffold(body: CustomButton(onTap: callback)),
    );
  }

  group('Custom Button', () {
    group('is button rendered correctly', () {
      testWidgets('and has all parts that it needs', (widgetTester) async {
        await widgetTester.pumpWidget(widgetUnderMethod(callback: null));
        final buttonLabelFinger = find.text('Get Advice');
        expect(buttonLabelFinger, findsOneWidget);
      });
    });

    group('should handle onTap', () {
      testWidgets('when someone has pressed the button', (widgetTester) async {
        final mockOnCustomButtonTap = MockOnCustomButtonTap();

        await widgetTester.pumpWidget(
          widgetUnderMethod(callback: mockOnCustomButtonTap.onTap),
        );
        final customButtonFinder = find.byType(CustomButton);
        await widgetTester.tap(customButtonFinder);
        widgetTester.pumpAndSettle();
        verify(() => mockOnCustomButtonTap.onTap()).called(1);
      });
    });
  });
}
