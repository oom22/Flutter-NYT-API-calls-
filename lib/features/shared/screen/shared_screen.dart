// lib/features/most_shared/screen/most_shared_screen.dart
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:news_project/network/models/article/article_model.dart';
import '../../../network/method/result_api.dart';
import '../../../network/models/result/result_model.dart';
import '../../../commn/widgets/custom_listtiel_widgets.dart';

class MostSharedScreen extends StatefulWidget {
  const MostSharedScreen({super.key});

  @override
  State<MostSharedScreen> createState() => _MostSharedScreenState();
}

class _MostSharedScreenState extends State<MostSharedScreen> {
  final api = GetIt.instance<ResultArtical>();
  int selectedPeriod = 1;
  late Future<List<ArticleModel>> futureArticles;
  @override
  void initState() {
    super.initState();
    futureArticles = fetchArticles();
  }

  Future<List<ArticleModel>> fetchArticles() async {
    final res = await api.getAllMailedArtical(period: selectedPeriod);
    return res.results;
  }

  void changePeriod(int period) {
    setState(() {
      selectedPeriod = period;
      futureArticles = fetchArticles();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF01565D),
        centerTitle: true,
        title: const Text(
          'Most Shared Articles',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: changePeriod,
            itemBuilder: (context) => const [
              PopupMenuItem(value: 1, child: Text('1 day')),
              PopupMenuItem(value: 7, child: Text('7 day')),
              PopupMenuItem(value: 30, child: Text('30 day')),
            ],
          ),
        ],
      ),
      body: FutureBuilder<ResultModel>(
        future: api.getAllSharedArticle(period: 1),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      snapshot.error.toString(),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => setState(() {}),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          final articles = snapshot.data!.results;
          return CustomBuilder(fetchArticles: () async => articles);
        },
      ),
    );
  }
}
