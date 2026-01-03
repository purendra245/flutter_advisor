import 'package:dartz/dartz.dart';
import 'package:flutter_advisor/data/repository/advicer_repository.dart';
import 'package:flutter_advisor/domain/failure/failures.dart';
import 'package:flutter_advisor/domain/model/advice_entity.dart';
import 'package:flutter_advisor/domain/use_cases/advicer_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'advice_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AdvicerRepository>()])
void main() {
  late MockAdvicerRepository mockAdvicerRepository;
  late AdvicerUsecase advicerUsecase;
  const testAdviceModel = AdviceEntity(advice: "Test advice", id: 1);
  const expectedAdviceModel = AdviceEntity(advice: "Test advice", id: 1);

  setUp(() {
    mockAdvicerRepository = MockAdvicerRepository();
    advicerUsecase = AdvicerUsecase(advicerRepository: mockAdvicerRepository);
  });

  group('advice use case test', () {
    group('should return advice entity', () {
      test('when advice repo return advice model', () async {
        when(
          mockAdvicerRepository.fetchAdvice(),
        ).thenAnswer((_) async => Right(testAdviceModel));
        final result = await advicerUsecase.getAdvice();
        expect(result.isLeft(), false);
        expect(result.isRight(), true);
        expect(result, Right<Failures, AdviceEntity>(expectedAdviceModel));
        verify(mockAdvicerRepository.fetchAdvice()).called(1);
        verifyNoMoreInteractions(mockAdvicerRepository);
      });
    });

    group('should return left with', () {
      test(
        'when advice repo return failure server exception (ServerFailure)',
        () async {
          when(
            mockAdvicerRepository.fetchAdvice(),
          ).thenAnswer((_) async => Left(ServerFailure()));

          final result = await advicerUsecase.getAdvice();
          expect(result.isLeft(), true);
          expect(result.isRight(), false);
          expect(result, Left<Failures, AdviceEntity>(ServerFailure()));
        },
      );

      test('when advice repo return failure other exception', () async {
        when(
          mockAdvicerRepository.fetchAdvice(),
        ).thenAnswer((_) async => Left(GeneralFailure()));

        final result = await advicerUsecase.getAdvice();
        expect(result.isLeft(), true);
        expect(result.isRight(), false);
        expect(result, Left<Failures, AdviceEntity>(GeneralFailure()));
      });
    });
  });
}
