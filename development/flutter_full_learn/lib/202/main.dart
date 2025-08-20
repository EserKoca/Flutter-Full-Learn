import 'package:flutter/material.dart';
import 'package:flutter_full_learn/101/app_bar_learn.dart';
import 'package:flutter_full_learn/101/button_learn.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      // İstersen Material 3 açabilirsin: ThemeData.dark(useMaterial3: true)
      theme: ThemeData.dark(),
      home: const AppBarLearnView(),
    );
  }
}
