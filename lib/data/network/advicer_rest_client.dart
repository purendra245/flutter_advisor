import '../model/advice_model.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
part 'advicer_rest_client.g.dart';

@RestApi(baseUrl: 'https://api.flutter-community.com/api/v1')
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;
  @GET('/advice')
  Future<AdviceModel> getAdvice();
}

void registerRestClient(GetIt getIt) {
  getIt.registerFactory<RestClient>(() => _RestClient(getIt()));
}
