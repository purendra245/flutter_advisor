import 'package:flutter_advisor/data/datasource/advice_remote_data_source.dart';
import 'package:flutter_advisor/data/exception/exceptions.dart';
import 'package:flutter_advisor/data/model/advice_model.dart';
import 'package:flutter_advisor/data/network/advicer_rest_client.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:test/test.dart';
import 'advice_remote_data_source_test.mocks.dart';

@GenerateMocks([RestClient])
void main() {
  // late MockDio mockDio;
  // late RestClient restClient;
  // late MockBaseOptions mockBaseOptions;
  late MockRestClient mockRestClient;
  late AdviceRemoteDataSource dataSourceTest;

  setUp(() {
    // mockDio = MockDio();
    // mockBaseOptions = MockBaseOptions();
    // when(mockDio.options).thenReturn(mockBaseOptions);
    // when(mockBaseOptions.queryParameters).thenReturn({});
    // restClient = RestClient(mockDio);

    mockRestClient = MockRestClient();
    dataSourceTest = AdviceRemoteDataSourceImpl(restClient: mockRestClient);
  });

  group('AdviceRemoteDataSource', () {
    group('should return AdviceModel', () {
      test('when client reesponse was 200 and has valid data', () async {
        final expectedModel = AdviceModel(advice: "Test advice", id: 1);

        // when(
        //   mockRestClient.getAdvice(),
        // ).thenAnswer((_) => Future<AdviceModel>.value(expectedModel));

        when(mockRestClient.getAdvice()).thenAnswer((_) async => expectedModel);

        final result = await dataSourceTest.fetchAdviceFromApi();

        expect(result.advice, expectedModel.advice);
        expect(result.id, expectedModel.id);
        expect(result, expectedModel);
      });
    });

    group('should throw ServerException', () {
      test('when client throws any network/server exception', () {
        final mockException = Exception('simulate network error');
        when(mockRestClient.getAdvice()).thenThrow(mockException);
        expect(
          () => dataSourceTest.fetchAdviceFromApi(),
          throwsA(isA<ServerException>()),
        );
        verify(mockRestClient.getAdvice()).called(1);
        verifyNoMoreInteractions(mockRestClient);
      });
    });
  });
}
