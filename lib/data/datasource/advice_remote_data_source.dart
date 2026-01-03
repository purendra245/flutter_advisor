import 'package:flutter/material.dart';
import '../exception/exceptions.dart';
import '../model/advice_model.dart';
import '../network/advicer_rest_client.dart';

abstract class AdviceRemoteDataSource {
  Future<AdviceModel> fetchAdviceFromApi();
}

class AdviceRemoteDataSourceImpl implements AdviceRemoteDataSource {
  final RestClient restClient;
  AdviceRemoteDataSourceImpl({required this.restClient});

  @override
  Future<AdviceModel> fetchAdviceFromApi() async {
    try {
      debugPrint("Hitting the API");
      final response = await restClient.getAdvice();
      debugPrint("Response received: ${response.advice}");
      return response;
    } catch (e) {
      debugPrint(e.toString());
      throw ServerException();
    }
  }
}
