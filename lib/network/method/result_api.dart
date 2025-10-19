import 'package:dio/dio.dart';
import 'package:news_project/network/errors/exception_handling.dart';
import 'package:news_project/network/models/result/result_model.dart';
import 'constent_api.dart';

class ResultArtical {
  final ConsteneApi _constentApi = ConsteneApi();

  Future<ResultModel> getAllViewdArticle({required int period}) async {
    final url =
        "${_constentApi.baseURL}${_constentApi.endpointsMostViewedall}$period.json";
    try {
      final response = await _constentApi.dio.get(
        url,
        queryParameters: {"api-key": "WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},

        // options: Options(headers: {"Accept": "application/json"}),
      );

      return ResultModelMapper.fromMap(response.data);
    } on DioException catch (e) {
      throw Exception(ExceptionHandling.safeError(e)); // <-- use it here
    } catch (_) {
      throw Exception('Failed to parse response.');
    }
  }

  Future<ResultModel> getAllSharedArticle({required int period}) async {
    final url =
        "${_constentApi.baseURL}${_constentApi.endpointsMostShared}$period.json";
    try {
      final response = await _constentApi.dio.get(
        url,
        queryParameters: {"api-key": "WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},
        // options: Options(headers: {"Accept": "application/json"}),
      );
      return ResultModelMapper.fromMap(response.data);
    } on DioException catch (e) {
      throw Exception(ExceptionHandling.safeError(e));
    } catch (_) {
      throw Exception('Failed to parse response.');
    }
  }

  Future<ResultModel> getAllMailedArtical({required int period}) async {
    try {
      final url =
          "${_constentApi.baseURL}${_constentApi.endpointsMostEmailed}$period.json";

      final response = await _constentApi.dio.get(
        url,
        queryParameters: {"api-key": "WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},
        // options: Options(headers: {"Accept": "application/json"}),
      );
      return ResultModelMapper.fromMap(response.data);
    } on DioException catch (e) {
      throw Exception(ExceptionHandling.safeError(e));
    } catch (_) {
      throw Exception('Failed to parse response.');
    }
  }
}
