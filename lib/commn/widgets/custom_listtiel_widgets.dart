// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class CustomListTiel extends StatelessWidget{
//   final String titel;
//   final String abstract;
//   final String byline;
//   final String publishedDate;
//   final String section;
//   const CustomListTiel({ required this.titel, required this.abstract,required  this.byline, required this.publishedDate, required this.section});
//   @override
//   Widget build(BuildContext context) {
// return ListTile(
//   title:Text(titel),
//     subtitle:Text(abstract),
//
//     trailing:IconButton(onPressed: (){}, icon: Icon(Icons.chevron_right)),
// );
//   }
//
// }
//
// import 'package:flutter/material.dart';
//
// import '../../network/models/article/article_model.dart';
//
// class CustomListTile extends StatelessWidget {
//   final ArticleModel article;
//
//   const CustomListTile({required this.article, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//       child: ListTile(
//         title: Text(article.title ?? '', style: TextStyle(fontWeight: FontWeight.bold)),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 4),
//             Text(article.abstract ?? ''),
//             SizedBox(height: 6),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(article.byline ?? 'No data', style: TextStyle(fontStyle: FontStyle.italic)),
//                 Text(article.publishedDate ?? ''),
//                 Text(article.section ?? '', style: TextStyle(fontWeight: FontWeight.w500)),
//               ],
//             ),
//           ],
//         ),
//         isThreeLine: true,
//         trailing: IconButton(
//           onPressed: () {},
//           icon: Icon(Icons.chevron_right),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../network/models/article/article_model.dart';

class CustomListTile extends StatelessWidget {
  final ArticleModel article;

  const CustomListTile({
    required this.article,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        title: Text(
          article.title?.trim().isNotEmpty == true
              ? article.title! : 'no data',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (article.abstract?.isNotEmpty == true) ...[
                Text(
                  article.abstract!,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
              ],
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      article.byline?.isNotEmpty == true
                          ? article.byline!
                          : 'Error name',
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 12,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    article.publishedDate ?? '',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                article.section ?? '',
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.blueGrey,
                ),
              ),
            ],
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }

}
