import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:news_project/commn/widgets/custom_listtiel_widgets.dart';
import 'package:news_project/network/method/result_api.dart';
import '../../../network/models/article/article_model.dart';
class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  final result=GetIt.I.get<ResultArtical>();
  Future<List<ArticleModel>>resPrinter() async {
    final res=await result.getAllViewdArticle(period: 1);
    return res.results;
  }
    // final result = MostViewdResultArtical();
    // final res = await result.getAllViewdArticle(period: 1);
    // return res.results;  }
  @override
  void initState() {
    super.initState();
    // resPrinter();
  }
  @override
  Widget build(BuildContext context) {
    final api=GetIt.instance<ResultArtical>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF01565D),
        centerTitle: true,
        title: const Text(
          'Most Viewed Articles',
          style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
        ),
        actions: [
          IconButton(onPressed: (){},
              icon: Icon(Icons.more_vert,color: Colors.white,))        ],
      ),
      body: CustomBuilder(
        fetchArticles: ()async {
          final res=await api.getAllMailedArtical(period: 1);
          return res.results;
        }
      )
      // SafeArea(
      //   child: FutureBuilder<List<ArticleModel>>(
      //     future:resPrinter() ,
      //     builder: (context, snapshot) {
      //       if (snapshot.connectionState == ConnectionState.waiting) {
      //         return const Center(child: CircularProgressIndicator());
      //       } else if (snapshot.hasError) {
      //         return Center(
      //           child: Text(
      //             'Error: ${snapshot.error}',
      //             style: const TextStyle(color: Colors.red),
      //           ),
      //         );
      //       } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
      //         return const Center(child: Text('No articles found.'));
      //       }
      //       final articles = snapshot.data!;
      //       return ListView.builder(
      //         padding: const EdgeInsets.all(8.0),
      //         itemCount: articles.length,
      //         itemBuilder: (context, index) {
      //           final article = articles[index];
      //           return Card(
      //             shape: RoundedRectangleBorder(
      //               borderRadius: BorderRadius.circular(16),
      //             ),
      //             elevation: 3,
      //             margin: const EdgeInsets.symmetric(vertical: 8),
      //             child: ListTile(
      //               title: Text(article.title ?? 'No Title',
      //                 overflow: TextOverflow.ellipsis,
      //                 maxLines: 1,
      //                 style: const TextStyle(
      //                   fontWeight: FontWeight.bold,
      //                   fontSize: 16,
      //                 ),
      //               ),
      //               subtitle: Column(
      //                 crossAxisAlignment: CrossAxisAlignment.start,
      //                 children: [
      //                   if (article.abstract != null)
      //                     Padding(
      //                       padding: const EdgeInsets.only(top: 6),
      //                       child: Text(
      //                         article.abstract!,
      //                         overflow: TextOverflow.ellipsis,
      //                         maxLines: 1,
      //                         style: const TextStyle(fontSize: 14, ),
      //                       ),
      //                     ),
      //                   if (article.byline != null)
      //                     Padding(
      //                       padding: const EdgeInsets.only(top: 4),
      //                       child: Text(
      //                         article.byline!,
      //                         style: const TextStyle(
      //                           color: Colors.grey,
      //                           fontSize: 12,
      //                         ),
      //                       ),
      //                     ),
      //                 ],
      //               ),
      //               trailing: const Icon(
      //                 Icons.arrow_forward_ios_rounded,
      //                 color: Colors.blueGrey,
      //                 size: 18,
      //               ),
      //               onTap: (){
      //                 Navigator.push(
      //                     context,
      //                     MaterialPageRoute(
      //                     builder: (context) => ArticleDetailsScreen(article: article,),
      //                 )
      //                 );
      //               },
      //             ),
      //           );
      //         },
      //       );
      //     },
      //   ),
      // ),
    );
  }}