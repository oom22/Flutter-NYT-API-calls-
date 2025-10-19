import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:news_project/commn/widgets/custom_listtiel_widgets.dart';
import 'package:news_project/commn/widgets/custom_popup_menu.dart';
import 'package:news_project/network/errors/exception_handling.dart';
import 'package:news_project/network/method/result_api.dart';
import '../../../main.dart';
import '../../../network/models/article/article_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final api = GetIt.instance<ResultArtical>();
  int selectedPeriod = 1;

  // كاشنق لكل مدة
  final Map<int, List<ArticleModel>> _cache = {};
  Future<void>? _prefetchFuture;

  @override
  void initState() {
    super.initState();
    _prefetchFuture = _prefetchAll(); // ننشئها مع بداية الصفحة
  }



  // يحملها جميعها
  Future<void> _prefetchAll() async {
    await Future.wait([_loadPeriod(1), _loadPeriod(7), _loadPeriod(30)]);
    if (mounted) setState(() {}); // سيت ستيت اذا الامور تمام
  }

  Future<void> _loadPeriod(int period) async {
    // اذا كان فيه بيانات يخرج
    if (_cache.containsKey(period)) return;
    try {
      final res = await api.getAllViewdArticle(period: period);
      // يخزن البيانات في الكاش
      _cache[period] = res.results;
    } catch (e) {
      if (mounted) {
        final msg = e is DioException
            ? ExceptionHandling.safeError(e)
            : e.toString();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading $period day(s): $msg')),
        );
      }
      _cache[period] = <ArticleModel>[]; // يحط لست فاضية اذا واجه مشاكل
    }
  }

  // هنا يتم العرض من الكاش
  Future<List<ArticleModel>> fetchArticles() async {
    // يتأكد اذا صار الكاش او لا واذا لا يناديه
    _prefetchFuture ??= _prefetchAll();

    // نتأكد انه فيه كاش للفترة اللي اخترناها
    if (_cache.containsKey(selectedPeriod)) {
      return Future.value(_cache[selectedPeriod]);
    }

    // اذا باقي مافي كاش يسويه
    try {
      await _prefetchFuture;
    } catch (_) {}
    // اذا كانت مو موجودة يرجع فاضي
    return _cache[selectedPeriod] ?? <ArticleModel>[];
  }

  void changePeriod(int period) {
    setState(() {
      selectedPeriod = period; // فقط تغيير الفترة، بدون نداء شبكة جديد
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
        leading: IconButton(
          icon: Icon(
            MyApp.of(context)!.isLightTheme ? Icons.dark_mode : Icons.light_mode,
            color: Colors.white,
          ),
          onPressed: () {
            MyApp.of(context)!.toggleTheme();
          },
        ),

        actions: [CustomPopupMenu(onSelected: changePeriod)],
      ),
      body: CustomBuilder(fetchArticles: fetchArticles),
    );
  }
}
