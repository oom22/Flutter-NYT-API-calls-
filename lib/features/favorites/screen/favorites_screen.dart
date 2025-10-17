// lib/features/favorites/screen/favorites_screen.dart
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:news_project/network/favorites/favorites_list.dart';
import '../../../commn/widgets/custom_listtiel_widgets.dart';
import '../../../network/models/article/article_model.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = GetIt.I<FavoritesRepo>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF01565D),
        centerTitle: true,
        title: const Text(
          'Favorites',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: ValueListenableBuilder<List<ArticleModel>>(
        valueListenable: repo.favorites,
        builder: (_, favs, __) {
          // Plug into your shared list widget
          return CustomBuilder(fetchArticles: () async => favs);
        },
      ),
    );
  }
}
