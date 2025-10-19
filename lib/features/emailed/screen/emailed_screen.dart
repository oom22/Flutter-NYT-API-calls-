import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../../../commn/widgets/custom_listtiel_widgets.dart';
import '../../../network/method/result_api.dart';
import '../../../network/models/article/article_model.dart';
import '../../../network/method/result_api.dart';
import '../../../network/models/result/result_model.dart';
import '../../../commn/widgets/custom_listtiel_widgets.dart';

class MostEmailedScreen extends StatefulWidget {
  const MostEmailedScreen({super.key});

  @override
  State<MostEmailedScreen> createState() => _MostEmailedScreenState();
}

class _MostEmailedScreenState extends State<MostEmailedScreen> {
  late final ResultArtical api;

  @override
  void initState() {
    super.initState();
    api = GetIt.I<ResultArtical>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF01565D),
        centerTitle: true,
        title: const Text(
          'Most Emailed',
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
        future: api.getAllMailedArtical(period: 1),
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
