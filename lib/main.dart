import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'model.dart';
import 'home.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => CounterModel(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "เดลน่ารักมากกกก",
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.lightBlueAccent,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
