import 'package:get_it/get_it.dart';

import '../method/result_api.dart';
final getIt=GetIt.instance;
void setup() {
  getIt.registerSingleton<ResultArtical>(ResultArtical());

}