import 'package:dartz/dartz.dart';
import '../failure/failures.dart';
import '../model/advice_entity.dart';

abstract class AdviceRepositoryRepo {
  Future<Either<Failures, AdviceEntity>> fetchAdvice();
}
