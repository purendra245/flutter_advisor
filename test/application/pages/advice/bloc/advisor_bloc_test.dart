import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_advisor/application/pages/advice/bloc/advicer_bloc.dart';
import 'package:test/test.dart';

void main() {
  group('Advisor Bloc', () {
    group('Should emit', () {
      blocTest<AdvicerBloc, AdvicerState>(
        'noting when no event is added',
        build: () => AdvicerBloc(),
        expect: () => const <AdvicerState>[],
      );

      blocTest(
        '[AdvicerStateLoading,AdvicerStateError] when Advisor Event is added',
        build: () => AdvicerBloc(),
        act: (bloc) => bloc.add(AdvicerRequestedEvent()),
        wait: const Duration(seconds: 3),
        expect: () => <AdvicerState>[
          AdvicerStateLoading(),
          // AdvicerStateLoaded(advice: 'Fake advice to test bloc'),
          AdvicerStateError(errorMessage: 'error message'),
        ],
      );
    });
  });
}
