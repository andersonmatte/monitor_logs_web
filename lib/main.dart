import 'package:flutter/material.dart';
import 'log_viewer_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Visualizador de Logs',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LogViewerPage(),
    );
  }
}
