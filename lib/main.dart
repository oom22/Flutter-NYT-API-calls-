import 'package:flutter/material.dart';
import 'network/result_api.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // مهم قبل أي كود async في main
  final result = ResultArtical();
final res=await result.getallartical(period: 1);
print(res);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Check console for API output'),
        ),
      ),
    );
  }
}
