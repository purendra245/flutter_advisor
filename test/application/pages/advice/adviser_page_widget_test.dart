import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advisor/application/core/services/theme_service.dart';
import 'package:flutter_advisor/application/pages/advice/advice_page.dart';
import 'package:flutter_advisor/application/pages/advice/cubit/advicer_cubit.dart';
import 'package:flutter_advisor/application/pages/advice/widgets/advice_fields.dart';
import 'package:flutter_advisor/application/pages/advice/widgets/error_msg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

class MockAdvicerCubit extends MockCubit<AdvicerCubitState>
    implements AdvicerCubit {}

void main() {
  Widget widgetUnderTest({required AdvicerCubit cubit}) {
    return MaterialApp(
      home: ChangeNotifierProvider(
        create: (context) => ThemeService(),
        child: BlocProvider<AdvicerCubit>(
          create: (context) => cubit,
          child: const AdvicePage(),
        ),
      ),
    );
  }

  group('Adviser Page', () {
    late AdvicerCubit mockAdvicerCubit;
    setUp(() {
      mockAdvicerCubit = MockAdvicerCubit();
    });
    group('should be displayed in ViewState', () {
      testWidgets('Initial when cubit Emits AdvicerInitial', (
        widgetTester,
      ) async {
        whenListen(
          mockAdvicerCubit,
          Stream.fromIterable(const [AdvicerInitial()]),
          initialState: const AdvicerInitial(),
        );
        await widgetTester.pumpWidget(widgetUnderTest(cubit: mockAdvicerCubit));

        final advicerInitialTextFinder = find.text(
          'Your advice is loading for you!',
        );
        expect(advicerInitialTextFinder, findsOneWidget);
      });

      testWidgets('Loading when cubit Emits AdvicerStateLoading', (
        widgetTester,
      ) async {
        whenListen(
          mockAdvicerCubit,
          Stream.fromIterable(const [AdvicerStateLoading()]),
          initialState: const AdvicerInitial(),
        );
        await widgetTester.pumpWidget(widgetUnderTest(cubit: mockAdvicerCubit));
        await widgetTester.pump();

        final advicerInitialTextFinder = find.byType(CircularProgressIndicator);
        expect(advicerInitialTextFinder, findsOneWidget);
      });

      testWidgets('Loaded when cubit Emits AdvicerStateLoaded', (
        widgetTester,
      ) async {
        whenListen(
          mockAdvicerCubit,
          Stream.fromIterable(const [AdvicerStateLoaded(advice: '42')]),
          initialState: const AdvicerInitial(),
        );
        await widgetTester.pumpWidget(widgetUnderTest(cubit: mockAdvicerCubit));
        await widgetTester.pump();

        final advicerLoadedTextFinder = find.byType(AdviceFields);
        final advicerText = widgetTester
            .widget<AdviceFields>(advicerLoadedTextFinder)
            .advice;

        expect(advicerLoadedTextFinder, findsOneWidget);
        expect(advicerText, '42');
      });

      testWidgets('Error when cubit Emits AdvicerStateError()', (
        widgetTester,
      ) async {
        whenListen(
          mockAdvicerCubit,
          Stream.fromIterable(const [AdvicerStateError(errorMessage: 'error')]),
          initialState: const AdvicerInitial(),
        );
        await widgetTester.pumpWidget(widgetUnderTest(cubit: mockAdvicerCubit));
        await widgetTester.pump();

        final advicerErrorTextFinder = find.byType(ErrorMsg);
        expect(advicerErrorTextFinder, findsOneWidget);
      });
    });
  });
}
