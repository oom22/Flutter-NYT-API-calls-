import 'package:flutter/material.dart';
import 'package:news_project/commn/widgets/thumbnail_widget.dart';
import '../../features/article_details/screen/article_details_screen.dart';
import '../../network/models/article/article_model.dart';
import '../../network/models/media/media_model.dart';
import '../../network/models/media_metadata/media-metadata_model.dart';

class CustomBuilder extends StatelessWidget {
  final Future<List<ArticleModel>> Function() fetchArticles;

  const CustomBuilder({super.key, required this.fetchArticles});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: fetchArticles(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error: ${snapshot.error}',
              style: const TextStyle(color: Colors.red),
            ),
          );
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No articles found.'));
        }

        final articles = snapshot.data!;

        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: articles.length,
          itemBuilder: (context, index) {
            final article = articles[index];
            final imageUrl = _pickImageUrl(article);

            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: ThumbnailWidget(url: imageUrl),
                title: Text(
                  article.title ?? 'No Title',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if ((article.abstract ?? '').isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          article.abstract!,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    if ((article.byline ?? '').isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          article.byline!,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Colors.blueGrey,
                  size: 18,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ArticleDetailsScreen(article: article),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

String? _pickImageUrl(ArticleModel a) {
  if ((a.media ?? []).isEmpty) return null;
  try {
    final MediaModel firstMedia = a.media!.first;
    final metaList = firstMedia.mediaMetadata as List<MediaMetadataModel>?;
    if (metaList != null && metaList.isNotEmpty) {
      final last = metaList.last;
      final url = last.url;
      if (url.isNotEmpty) return url;
    }
  } catch (_) {}
  return null;
}
