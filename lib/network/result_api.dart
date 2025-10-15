import 'package:dio/dio.dart';
import 'package:news_project/network/models/article/article_model.dart';
import 'constent_api.dart';
import 'models/result/result_model.dart';

class ResultArtical {
  final ConsteneApi _constentApi = ConsteneApi();
  Future<ArticleModel> getallartical({required int period}) async {
    try {
      Response response = await _constentApi.dio.get(
        queryParameters: {"api-key": "WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},
        _constentApi.baseURL +
            _constentApi.endpointsMostViewedall +
            "$period.json",
        options: Options(headers: {"Accept": "application/json"}),
      );

      return ArticleModelMapper.fromMap(response.data);
    } on DioException catch (error) {
      throw FormatException(error.response?.data["fault"]);
    } catch (error) {
      throw FormatException("Error:$error");
    }
  }
}
