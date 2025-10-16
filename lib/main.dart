import 'package:flutter/material.dart';
import 'package:news_project/features/navigation/screen/navigation_screen.dart';
import 'network/result_api.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // مهم قبل أي كود async في main
  final result = MostMailedResultArtical();
  final res = await result.getAllMailedArtical(period: 1);
  print(res);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        home:
        Scaffold(
            body: NavigationScreenState()));
  }
}
