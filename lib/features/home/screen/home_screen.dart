import 'package:flutter/material.dart';
import 'package:news_project/network/models/result/result_model.dart';
import 'package:news_project/network/result_api.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<String> resPrinter() async {
    final result = MostViewdResultArtical();
    final res = await result.getAllViewdArticle(period: 1);
    return res.toString();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FutureBuilder(
                future: resPrinter(),
                builder:
                    (BuildContext context, AsyncSnapshot<String> snapshot) {
                      if (snapshot.hasData) {
                        return Text(snapshot.data!);
                      } else {
                        return CircularProgressIndicator();
                      }
                    },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
