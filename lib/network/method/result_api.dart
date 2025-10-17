import 'package:dio/dio.dart';
import 'package:news_project/network/models/result/result_model.dart';
import 'constent_api.dart';

class ResultArtical {
  final ConsteneApi _constentApi = ConsteneApi();
  Future<ResultModel> getAllViewdArticle({required int period}) async {
    try {
      final url =
          "${_constentApi.baseURL}${_constentApi.endpointsMostViewedall}$period.json";

      final response = await _constentApi.dio.get(
        url,
        queryParameters: {"api-key": "WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},
        options: Options(headers: {"Accept": "application/json"}),
      );
      return ResultModelMapper.fromMap(response.data);
    } on DioException catch (error) {
      throw FormatException(error.response?.data["fault"]);
    } catch (error) {
      throw FormatException("Error:$error");
    }
  }
  ///
  ///
  ///
  Future<ResultModel> getAllSharedArticle({required int period}) async {
    try {
      final url =
          "${_constentApi.baseURL}${_constentApi.endpointsMostShared}$period.json";

      final response = await _constentApi.dio.get(
        url,
        queryParameters: {"api-key": "WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},
        options: Options(headers: {"Accept": "application/json"}),
      );
      return ResultModelMapper.fromMap(response.data);
    } on DioException catch (error) {
      throw FormatException(error.response?.data["fault"]);
    } catch (error) {
      throw FormatException("Error:$error");
    }
  }
  //
//
//
  Future<ResultModel> getAllMailedArtical({required int period}) async {
    try {
      final url =
          "${_constentApi.baseURL}${_constentApi.endpointsMostEmailed}$period.json";

      final response = await _constentApi.dio.get(
        url,
        queryParameters: {"api-key": "WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},
        options: Options(headers: {"Accept": "application/json"}),
      );
      return ResultModelMapper.fromMap(response.data);
    } on DioException catch (error) {
      throw FormatException(error.response?.data["fault"]);
    } catch (error) {
      throw FormatException("Error:$error");
    }
  }

}
