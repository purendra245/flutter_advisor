import 'package:dartz/dartz.dart';
import '../datasource/advice_remote_data_source.dart';
import '../exception/exceptions.dart';
import '../../domain/failure/failures.dart';
import '../../domain/model/advice_entity.dart';
import '../../domain/repository_repo/advice_repo.dart';

class AdvicerRepository extends AdviceRepositoryRepo {
  final AdviceRemoteDataSource remoteDataSource;
  AdvicerRepository({required this.remoteDataSource});

  @override
  Future<Either<Failures, AdviceEntity>> fetchAdvice() async {
    try {
      final result = await remoteDataSource.fetchAdviceFromApi();
      return right(result.toEntity());
    } on ServerException catch (_) {
      return left(ServerFailure());
    } catch (e) {
      return left(GeneralFailure());
    }
  }
}
