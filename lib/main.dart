import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:zuntra_task/view/dashboard/screen/product_dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modern E-Commerce',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xfff5f5f5),
      ),
      home: const ProductDashboard(),
    );
  }
}

