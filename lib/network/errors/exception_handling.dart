import 'package:dio/dio.dart';

class ExceptionHandling {
  static String safeError(DioException e) {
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
      if (fault.isNotEmpty) return fault;
      if (status == 401 || status == 403) return 'Unauthorized.';
      if (status == 429) return 'too many requests';
      if (status == 404) return 'Not found.';
      if (status != null && status >= 500)
        return 'Server error. Please try later.';
      return 'Request failed with status $status.';
    }
    return e.message ?? 'Unexpected network error.';
  }

  // Keep helpers private.
  static String _extractFaultMessage(dynamic data) {
    try {
      if (data is Map && data['fault'] is Map) {
        final f = data['fault'] as Map;
        final msg = (f['faultstring'] ?? f['message'] ?? '').toString();
        return msg.isNotEmpty ? msg : 'Request failed.';
      }
    } catch (_) {}
    return '';
  }
}
