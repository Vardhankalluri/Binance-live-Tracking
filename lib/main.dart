import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/ pages/home_page.dart';

void main() {
  runApp(const BinanceApp());
}

class BinanceApp extends StatelessWidget {
  const BinanceApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: HomePage(),
    );
  }
}
