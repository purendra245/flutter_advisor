import 'package:dio/dio.dart';
import '../application/pages/advice/cubit/advicer_cubit.dart';
import 'datasource/advice_remote_data_source.dart';
import 'network/advicer_rest_client.dart';
import 'repository/advicer_repository.dart';
import '../domain/repository_repo/advice_repo.dart';
import '../domain/use_cases/advicer_usecase.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupInjection() async {
  getIt.registerFactory<Dio>(() => Dio());
  registerRestClient(getIt);
  getIt.registerFactory<AdviceRemoteDataSource>(
    () => AdviceRemoteDataSourceImpl(restClient: getIt()),
  );
  getIt.registerFactory<AdviceRepositoryRepo>(
    () => AdvicerRepository(remoteDataSource: getIt()),
  );
  getIt.registerFactory(() => AdvicerUsecase(advicerRepository: getIt()));
  getIt.registerFactory(() => AdvicerCubit(advicerUsecase: getIt()));
}
