import 'package:dio/dio.dart';
import 'package:news_project/network/models/result/result_model.dart';
import 'constent_api.dart';

// ---- minimal helpers (no new classes) ----
String _extractFaultMessage(dynamic data) {
  try {
    if (data is Map && data['fault'] is Map) {
      final f = data['fault'] as Map;
      final msg = (f['faultstring'] ?? f['message'] ?? '').toString();
      return msg.isNotEmpty ? msg : 'Request failed.';
    }
  } catch (_) {}
  return '';
}

String _friendlyDioMessage(DioException e) {
  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.sendTimeout ||
      e.type == DioExceptionType.receiveTimeout) {
    return 'The request timed out. Please try again.';
  }
  if (e.type == DioExceptionType.connectionError) {
    return 'No internet connection.';
  }
  if (e.type == DioExceptionType.badResponse) {
    final status = e.response?.statusCode;
    final fault = _extractFaultMessage(e.response?.data);
    if (fault.isNotEmpty) return fault; // e.g., "Invalid ApiKey"
    if (status == 401 || status == 403) return 'Unauthorized.';
    if (status == 404) return 'Not found.';
    if (status != null && status >= 500)
      return 'Server error. Please try later.';
    return 'Request failed with status $status.';
  }
  return e.message ?? 'Unexpected network error.';
}

void _ensurePeriod(int p) {
  if (p != 1 && p != 7 && p != 30) {
    throw Exception('Period must be 1, 7, or 30.');
  }
}
// ------------------------------------------

class ResultArtical {
  final ConsteneApi _constentApi = ConsteneApi();

  Future<ResultModel> getAllViewdArticle({required int period}) async {
    _ensurePeriod(period);
    final url =
        "${_constentApi.baseURL}${_constentApi.endpointsMostViewedall}$period.json";
    try {
      final response = await _constentApi.dio.get(
        url,
        queryParameters: {"api-key": "WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},
        options: Options(headers: {"Accept": "application/json"}),
      );
      return ResultModelMapper.fromMap(response.data);
    } on DioException catch (e) {
      throw Exception(_friendlyDioMessage(e));
    } catch (_) {
      throw Exception('Failed to parse response.');
    }
  }

  Future<ResultModel> getAllSharedArticle({required int period}) async {
    _ensurePeriod(period);
    final url =
        "${_constentApi.baseURL}${_constentApi.endpointsMostShared}$period.json";
    try {
      final response = await _constentApi.dio.get(
        url,
        queryParameters: {"api-key": "WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},
        options: Options(headers: {"Accept": "application/json"}),
      );
      return ResultModelMapper.fromMap(response.data);
    } on DioException catch (e) {
      throw Exception(_friendlyDioMessage(e));
    } catch (_) {
      throw Exception('Failed to parse response.');
    }
  }

  Future<ResultModel> getAllMailedArtical({required int period}) async {
    _ensurePeriod(period);
    final url =
        "${_constentApi.baseURL}${_constentApi.endpointsMostEmailed}$period.json";
    try {
      final response = await _constentApi.dio.get(
        url,
        queryParameters: {"api-key": "WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9"},
        options: Options(headers: {"Accept": "application/json"}),
      );
      return ResultModelMapper.fromMap(response.data);
    } on DioException catch (e) {
      throw Exception(_friendlyDioMessage(e));
    } catch (_) {
      throw Exception('Failed to parse response.');
    }
  }
}
