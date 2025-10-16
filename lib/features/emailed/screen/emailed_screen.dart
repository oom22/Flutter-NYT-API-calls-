import 'package:flutter/material.dart';
import 'package:news_project/network/result_api.dart';

class MostEmailedScreen extends StatefulWidget {
  const MostEmailedScreen({super.key});

  @override
  State<MostEmailedScreen> createState() => _MostEmailedScreen();
}

class _MostEmailedScreen extends State<MostEmailedScreen> {
  Future<String> resPrinter() async {
    final result = MostMailedResultArtical();
    final res = await result.getAllMailedArtical(period: 1);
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
