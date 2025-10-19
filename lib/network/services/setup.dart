import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:news_project/app_them/app_them.dart';
import 'package:news_project/network/favorites/favorites_list.dart';

import '../method/result_api.dart';

void setup() async {
  GetIt.I.registerSingleton<ResultArtical>(ResultArtical());
  GetIt.I.registerSingleton<FavoritesRepo>(FavoritesRepo(GetStorage()));
  await GetIt.instance<FavoritesRepo>().init();

}

class AppSetupThem{
  static ThemeData get light => lightTheme;
  static ThemeData get dark => darkTheme;
}
