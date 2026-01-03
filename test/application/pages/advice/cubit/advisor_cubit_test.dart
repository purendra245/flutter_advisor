import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_advisor/application/pages/advice/cubit/advicer_cubit.dart';
import 'package:flutter_advisor/domain/failure/failures.dart';
import 'package:flutter_advisor/domain/model/advice_entity.dart';
import 'package:flutter_advisor/domain/use_cases/advicer_usecase.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class MockAdvicerUsecase extends Mock implements AdvicerUsecase {}

void main() {
  group('adviser cubit', () {
    MockAdvicerUsecase mockAdvicerUsecase = MockAdvicerUsecase();
    group('should emit', () {
      blocTest(
        'nothing when no method is called',
        build: (() => AdvicerCubit(advicerUsecase: mockAdvicerUsecase)),
        expect: () => const <AdvicerCubitState>[],
      );

      blocTest(
        '[AdvicerStateLoading,AdvicerStateLoaded] when adviseRequested() is called]',
        setUp: () => when(() => mockAdvicerUsecase.getAdvice()).thenAnswer(
          (_) => Future.value(
            const Right<Failures, AdviceEntity>(
              AdviceEntity(advice: 'advice', id: 1),
            ),
          ),
        ),
        build: (() => AdvicerCubit(advicerUsecase: mockAdvicerUsecase)),
        act: (cubit) => cubit.adviseRequested(),
        expect: () => <AdvicerCubitState>[
          AdvicerStateLoading(),
          AdvicerStateLoaded(advice: 'advice'),
        ],
      );
    });
    group(
      '[AdvicerStateLoading,AdvicerStateError] when adviseRequested() is called',
      () {
        blocTest(
          'and a serverfailure occurs',
          setUp: () => when(() => mockAdvicerUsecase.getAdvice()).thenAnswer(
            (_) => Future.value(Left<Failures, AdviceEntity>(ServerFailure())),
          ),
          build: () => AdvicerCubit(advicerUsecase: mockAdvicerUsecase),
          act: (cubit) => cubit.adviseRequested(),
          expect: () => const <AdvicerCubitState>[
            AdvicerStateLoading(),
            AdvicerStateError(errorMessage: serverFailureMessage),
          ],
        );

        blocTest(
          'and a cache failure occurs',
          setUp: () => when(() => mockAdvicerUsecase.getAdvice()).thenAnswer(
            (_) => Future.value(Left<Failures, AdviceEntity>(CacheFailure())),
          ),
          build: () => AdvicerCubit(advicerUsecase: mockAdvicerUsecase),

          act: (cubit) => cubit.adviseRequested(),
          expect: () => const <AdvicerCubitState>[
            AdvicerStateLoading(),
            AdvicerStateError(errorMessage: cacheFailureMessage),
          ],
        );

        blocTest(
          'and a general failure occurs',
          setUp: () => when(() => mockAdvicerUsecase.getAdvice()).thenAnswer(
            (_) => Future.value(Left<Failures, AdviceEntity>(GeneralFailure())),
          ),
          build: () => AdvicerCubit(advicerUsecase: mockAdvicerUsecase),

          act: (cubit) => cubit.adviseRequested(),
          expect: () => const <AdvicerCubitState>[
            AdvicerStateLoading(),
            AdvicerStateError(errorMessage: generalFailureMessage),
          ],
        );
      },
    );
  });
}
