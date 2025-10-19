// lib/features/most_shared/screen/most_shared_screen.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:news_project/network/errors/exception_handling.dart';
import 'package:news_project/network/models/article/article_model.dart';
import '../../../network/method/result_api.dart';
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
    try {
      final res = await api.getAllSharedArticle(period: selectedPeriod);
      return res.results;
    } catch (e) {
      if (mounted) {
        final errorMessage = e is DioException
            ? ExceptionHandling.safeError(e)
            : e.toString();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorMessage)));
      }

      return <ArticleModel>[];
    }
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
          'Most Viewed Articles',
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
      body: CustomBuilder(fetchArticles: fetchArticles),
    );
  }
}
