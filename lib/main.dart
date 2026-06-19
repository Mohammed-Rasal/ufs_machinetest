import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ufs_machinetest/controller/productController.dart';
import 'package:ufs_machinetest/views/productView.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductController()..fetchData()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Productview(),
    );
  }
}

