import 'package:dio/dio.dart';

class ConsteneApi {
  String baseURL = "http://api.nytimes.com/svc/mostpopular/v2";
  Dio dio = Dio();
  String endpointsMostEmailed = "/emailed/";
  String endpointsMostShared = "/shared/";
  // String endpointsMostSharedType = "/shared/{period}/{share_type}.json";
  // String endpointsMostViewed = "/viewed/{period}.json";
  String endpointsMostViewedall = "/mostviewed/all-sections/";

  //Api Key:
  // String apiKey='WbbAZ30tRQWcquAIwQL7eKFuwh0D2wK9';
}
