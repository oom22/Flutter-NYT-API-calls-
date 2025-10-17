// lib/network/favorites/favorites_repo.dart
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import '../models/article/article_model.dart';

class FavoritesRepo {
  FavoritesRepo(this._box);

  final GetStorage _box;
  static const _key = 'favorites_v1';

  // Live list you can listen to (for rebuilds)
  final ValueNotifier<List<ArticleModel>> favorites = ValueNotifier([]);

  Future<void> init() async {
    try {
      final raw = _box.read<List<dynamic>>(_key) ?? [];
      favorites.value = raw
          .whereType<String>()
          .map((s) {
            try {
              return ArticleModelMapper.fromJson(s);
            } catch (_) {
              return null; // skip corrupted entries
            }
          })
          .whereType<ArticleModel>()
          .toList(growable: true);
    } catch (_) {
      favorites.value = [];
    }
  }

  List<ArticleModel> getAll() => List.unmodifiable(favorites.value);

  bool isFavorite(ArticleModel a) => favorites.value.any((x) => x.id == a.id);

  void toggle(ArticleModel a) {
    final list = List<ArticleModel>.from(favorites.value);
    final i = list.indexWhere((x) => x.id == a.id);
    if (i >= 0) {
      list.removeAt(i);
    } else {
      list.add(a);
    }
    favorites.value = list;
    _persist(list);
  }

  void _persist(List<ArticleModel> list) {
    try {
      final serialized = list.map((a) => a.toJson()).toList();
      _box.write(_key, serialized);
    } catch (_) {
      // swallow persist errors to avoid UI crashes
    }
  }
}
