import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:news_project/commn/widgets/custom_listtiel_widgets.dart';
import 'package:news_project/network/method/result_api.dart';
import '../../../network/models/article/article_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final result = GetIt.I.get<ResultArtical>();
  Future<List<ArticleModel>> resPrinter() async {
    final res = await result.getAllViewdArticle(period: 1);
    return res.results;
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final api = GetIt.instance<ResultArtical>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF01565D),
        centerTitle: true,
        title: const Text(
          'Most Viewed Articles',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),
      body: CustomBuilder(
        fetchArticles: () async {
          final res = await api.getAllMailedArtical(period: 1);
          return res.results;
        },
      ),
    );
  }
}
