import 'package:flutter/material.dart';
import 'package:news_project/network/models/article/article_model.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleDetailsScreen extends StatelessWidget {
  const ArticleDetailsScreen({super.key, required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    final imageUrl = _pickImageUrl(article);
    final published = _formatDate(article.publishedDate);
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
              onPressed: () => Navigator.of(context).maybePop(),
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
                  ? Container(color: Colors.grey.shade300)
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
                      article.type!.toUpperCase(),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 1.5,
                        color: Colors.grey,
                      ),
                    ),
                  const SizedBox(height: 6),
                  Text(
                    article.title ?? 'Untitled article',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if ((article.byline ?? '').isNotEmpty || published != null)
                    Row(
                      children: [
                        if ((article.byline ?? '').isNotEmpty)
                          Flexible(
                            child: Text(
                              article.byline!,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: Colors.grey[700]),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        if ((article.byline ?? '').isNotEmpty &&
                            published != null)
                          const SizedBox(width: 10),
                        if (published != null)
                          Text(
                            published,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: Colors.grey[700]),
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
                            .where((t) => t.trim().isNotEmpty)
                            .map(
                              (t) => Chip(
                                label: Text(t),
                                avatar: const Icon(Icons.tag, size: 16),
                                visualDensity: VisualDensity.compact,
                              ),
                            )
                            .toList(),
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

  String? _formatDate(String? iso) {
    if (iso == null || iso.isEmpty) return null;
    final dt = DateTime.tryParse(iso);
    if (dt == null) return iso;
    final mm = dt.month.toString().padLeft(2, '0');
    final dd = dt.day.toString().padLeft(2, '0');
    return '${dt.year}-$mm-$dd';
  }

  Future<void> _openUrl(String? url) async {
    if (url == null || url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
