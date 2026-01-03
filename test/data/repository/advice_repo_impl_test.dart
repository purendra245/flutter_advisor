import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_advisor/data/datasource/advice_remote_data_source.dart';
import 'package:flutter_advisor/data/exception/exceptions.dart';
import 'package:flutter_advisor/data/model/advice_model.dart';
import 'package:flutter_advisor/data/repository/advicer_repository.dart';
import 'package:flutter_advisor/domain/failure/failures.dart';
import 'package:flutter_advisor/domain/model/advice_entity.dart';
import 'package:flutter_advisor/domain/repository_repo/advice_repo.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:test/test.dart';

import 'advice_repo_impl_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AdviceRemoteDataSourceImpl>()])
void main() {
  const testAdviceModel = AdviceModel(advice: "Test advice", id: 1);
  const expectedAdviceModel = AdviceEntity(advice: "Test advice", id: 1);

  late MockAdviceRemoteDataSourceImpl mockRemoteDataSource;
  late AdviceRepositoryRepo advicerRepositoryTest;

  setUp(() {
    mockRemoteDataSource = MockAdviceRemoteDataSourceImpl();
    advicerRepositoryTest = AdvicerRepository(
      remoteDataSource: mockRemoteDataSource,
    );
  });

  group('advice repo impl', () {
    group('should return advice entity', () {
      test('when remote data source returns advice model', () async {
        when(
          mockRemoteDataSource.fetchAdviceFromApi(),
        ).thenAnswer((realInvocation) async => testAdviceModel);

        final result = await advicerRepositoryTest.fetchAdvice();

        expect(result, Right<Failures, AdviceEntity>(expectedAdviceModel));
        expect(result.isLeft(), false);
        expect(result.isRight(), true);
        verify(mockRemoteDataSource.fetchAdviceFromApi()).called(1);
        verifyNoMoreInteractions(mockRemoteDataSource);
      });
    });

    group('should return left with ', () {
      test('a server failure when a server exception occurs', () async {
        when(
          mockRemoteDataSource.fetchAdviceFromApi(),
        ).thenThrow(ServerException());

        final result = await advicerRepositoryTest.fetchAdvice();

        expect(result.isLeft(), true);
        expect(result.isRight(), false);

        expect(result, Left<Failures, AdviceEntity>(ServerFailure()));
      });
      test('a General failure when all other exception occurs', () async {
        when(
          mockRemoteDataSource.fetchAdviceFromApi(),
        ).thenThrow(SocketException('test'));

        final result = await advicerRepositoryTest.fetchAdvice();

        expect(result.isLeft(), true);
        expect(result.isRight(), false);
        expect(result, Left<Failures, AdviceEntity>(GeneralFailure()));
      });
    });
  });
}
