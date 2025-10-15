import 'package:dio/dio.dart';
import 'constent_api.dart';
import 'models/result/result_model.dart';

class ResultArtical{
  final ConsteneApi _constentApi=ConsteneApi();
  Future<ResultModel> getallartical({
    required int period,
  }) async {
    try {
      final response = await _constentApi.dio.get(
        queryParameters: {"api-key":"WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},
        _constentApi.endpointsMostViewedall + "$period.json",
      );

      final results = response.data;
      print(results);
      return  ResultModelMapper.fromMap(results);
    } on DioException catch (error) {
      throw FormatException(error.response?.data["fault"]);
    } catch (error) {
      throw FormatException("Error:$error");
    }
  }

}