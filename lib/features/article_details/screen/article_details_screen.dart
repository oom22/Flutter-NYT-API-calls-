import 'package:flutter/material.dart';
import 'package:news_project/network/models/article/article_model.dart';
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
      if ((article.column ?? '').isNotEmpty) article.column!,
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 260,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                tooltip: 'Open in browser',
                icon: const Icon(Icons.open_in_new),
                onPressed: () => _openUrl(article.url),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: imageUrl == null
                  ? Container(color: Colors.grey)
                  : Ink.image(image: NetworkImage(imageUrl), fit: BoxFit.cover),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if ((article.type ?? '').isNotEmpty)
                    Text(
                      article.type ?? "Type Unknown",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                  const SizedBox(height: 6),
                  Text(
                    article.title ?? 'Untitled article',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  if ((article.byline ?? '').isNotEmpty || published != null)
                    Row(
                      children: [
                        if ((article.byline ?? '').isNotEmpty)
                          Flexible(
                            child: Text(
                              article.byline!,
                              style: TextStyle(
                                color: Colors.blueGrey,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        if ((article.byline ?? '').isNotEmpty &&
                            published != null)
                          const SizedBox(width: 10),
                        if (published != null)
                          Text(
                            published,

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
                                avatar: const Icon(Icons.tag, size: 16),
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
                          backgroundColor: Color(0xFF01565D)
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
      final dynamic firstMedia = a.media!.first;
      final metaList = firstMedia.mediaMetadata as List<dynamic>?;
      if (metaList != null && metaList.isNotEmpty) {
        final dynamic last = metaList.last;
        final url = last.url;
        if (url is String && url.trim().isNotEmpty) return url;
      }
      final fallbackUrl = firstMedia.url;
      if (fallbackUrl is String && fallbackUrl.trim().isNotEmpty) {
        return fallbackUrl;
      }
    } catch (_) {}
    return null;
  }

  Future<void> _openUrl(String? url) async {
    if (url == null || url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
