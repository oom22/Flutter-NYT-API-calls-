import 'package:flutter/material.dart';
import 'package:news_project/features/emailed/screen/emailed_screen.dart';
import 'package:news_project/features/favorites/screen/favorites_screen.dart';
import 'package:news_project/features/home/screen/home_screen.dart';
import 'package:news_project/features/shared/screen/shared_screen.dart';

class NavigationController {
  int index = 0;
  List<Widget> pages = [
    HomeScreen(),
    MostSharedScreen(),
    MostEmailedScreen(),
    FavoritesScreen(),
  ];
}
