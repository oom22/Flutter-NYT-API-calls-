import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../../../commn/widgets/custom_listtiel_widgets.dart';
import '../../../network/method/result_api.dart';
import '../../../network/models/article/article_model.dart';
class MostEmailedScreen extends StatefulWidget {
  const MostEmailedScreen({super.key});

  @override
  State<MostEmailedScreen> createState() => _MostEmailedScreen();
}

class _MostEmailedScreen extends State<MostEmailedScreen> {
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
    final api=GetIt.instance<ResultArtical>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF01565D),
        centerTitle: true,
        title: const Text(
          'Most Shared By Emaild ',
          style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
        ),
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.more_vert,color: Colors.white,),
            onSelected: changePeriod,
            itemBuilder: (context) => const [
              PopupMenuItem(value: 1, child: Text('1 day')),
              PopupMenuItem(value: 7, child: Text('7 day')),
              PopupMenuItem(value: 30, child: Text('30 day')),
            ],
          ),
        ],
      ),
      body:
      CustomBuilder(
          fetchArticles: ()async {
            final res=await api.getAllMailedArtical(period: 1);
            return res.results;
          }
      )
    );
  }}

