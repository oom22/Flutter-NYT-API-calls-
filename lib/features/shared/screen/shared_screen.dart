import 'package:flutter/material.dart';
import 'package:news_project/network/result_api.dart';

class MostSharedScreen extends StatefulWidget {
  const MostSharedScreen({super.key});

  @override
  State<MostSharedScreen> createState() => _MostSharedScreen();
}

class _MostSharedScreen extends State<MostSharedScreen> {
  Future<String> resPrinter() async {
    final result = MostSharedResultArtical();
    final res = await result.getAllSharedArticle(period: 1);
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
