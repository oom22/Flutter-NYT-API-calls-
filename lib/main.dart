import 'package:flutter/material.dart';
import 'package:news_project/features/navigation/screen/navigation_screen.dart';

import 'network/services/setup.dart';
void main() {
  setup();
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
            body: NavigationScreenState()));}
}
