import 'package:dio/dio.dart';

class ConsteneApi {
  String baseURL = "http://api.nytimes.com/svc/mostpopular/v2";
  Dio dio = Dio();
  String endpointsMostEmailed = "/emailed/";
  String endpointsMostShared = "/shared/";

  String endpointsMostViewedall = "/mostviewed/all-sections/";
}
