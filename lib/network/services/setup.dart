import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:news_project/network/favorites/favorites_list.dart';

import '../method/result_api.dart';

final getIt = GetIt.instance;
void setup() async {
  getIt.registerSingleton<ResultArtical>(ResultArtical());
  getIt.registerSingleton<FavoritesRepo>(FavoritesRepo(GetStorage()));
  await getIt<FavoritesRepo>().init();
}
