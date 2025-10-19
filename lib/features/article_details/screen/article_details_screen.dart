import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:news_project/network/favorites/favorites_list.dart';
import 'package:news_project/network/models/article/article_model.dart';
import 'package:news_project/network/models/media/media_model.dart';
import 'package:news_project/network/models/media_metadata/media-metadata_model.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleDetailsScreen extends StatelessWidget {
  const ArticleDetailsScreen({super.key, required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    final imageUrl = _pickImageUrl(article);
    final published = article.publishedDate;
    final chips = <String>[
      if ((article.section ?? '').isNotEmpty) article.section!,
      if ((article.subsection ?? '').isNotEmpty) article.subsection!,
      if ((article.source ?? '').isNotEmpty) article.source!,
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: imageUrl == null
                  ? Container(color: Colors.grey)
                  : Ink.image(image: NetworkImage(imageUrl), fit: BoxFit.cover),
            ),
            actions: [
              ValueListenableBuilder<List<ArticleModel>>(
                valueListenable: GetIt.I<FavoritesRepo>().favorites,
                builder: (_, favs, __) {
                  final repo = GetIt.I<FavoritesRepo>();
                  final isFav = repo.isFavorite(article);
                  return IconButton(
                    tooltip: isFav
                        ? 'Remove from favorites'
                        : 'Add to favorites',
                    icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                    color: Colors.white,
                    onPressed: () => repo.toggle(article),
                  );
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if ((article.type ?? '').isNotEmpty)
                    Text(
                      article.type!,
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                  const SizedBox(height: 6),
                  Text(
                    article.title ?? 'Untitled article',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  if ((article.byline ?? '').isNotEmpty)
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            article.byline!,
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        if (published != null) const SizedBox(width: 10),

                        Text(
                          published!,

                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 12),
                  if ((article.abstract ?? '').isNotEmpty)
                    Text(
                      article.abstract!,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  const SizedBox(height: 12),
                  if (chips.isNotEmpty ||
                      (article.desFacet?.isNotEmpty ?? false))
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ...chips.map(
                          (c) => Chip(
                            label: Text(c),
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                        ...(article.desFacet ?? [])
                            .where((t) => t.isNotEmpty)
                            .map(
                              (t) => Chip(
                                label: Text(t),
                                visualDensity: VisualDensity.compact,
                              ),
                            ),
                      ],
                    ),
                  const SizedBox(height: 20),
                  if ((article.url ?? '').isNotEmpty)
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        icon: const Icon(Icons.open_in_browser),
                        label: const Text('Read full article'),
                        onPressed: () => _openUrl(article.url),
                        style: FilledButton.styleFrom(
                          backgroundColor: Color(0xFF01565D),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String? _pickImageUrl(ArticleModel a) {
    if ((a.media ?? []).isEmpty) return null;
    try {
      final MediaModel firstMedia = a.media!.first;
      final metaList = firstMedia.mediaMetadata as List<MediaMetadataModel>?;
      if (metaList != null && metaList.isNotEmpty) {
        final dynamic last = metaList.last;
        final url = last.url;
        if (url is String && url.trim().isNotEmpty) return url;
      }
    } catch (_) {}
    return null;
  }

  Future<void> _openUrl(String? url) async {
    if (url == null || url.isEmpty) return;
    final uri = Uri.parse(url);

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
