import 'package:dartz/dartz.dart';
import '../failure/failures.dart';
import '../model/advice_entity.dart';
import '../repository_repo/advice_repo.dart';

class AdvicerUsecase {
  final AdviceRepositoryRepo advicerRepository;
  AdvicerUsecase({required this.advicerRepository});

  Future<Either<Failures, AdviceEntity>> getAdvice() async {
    return advicerRepository.fetchAdvice();
  }
}
