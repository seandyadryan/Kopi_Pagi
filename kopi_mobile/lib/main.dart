import 'package:flutter/material.dart';

import 'controllers/app_controller.dart';
import 'views/app_shell.dart';

void main() {
  runApp(const KopiPagiApp());
}

class KopiPagiApp extends StatefulWidget {
  const KopiPagiApp({super.key});

  @override
  State<KopiPagiApp> createState() => _KopiPagiAppState();
}

class _KopiPagiAppState extends State<KopiPagiApp> {
  final AppController controller = AppController();

  @override
  void initState() {
    super.initState();
    controller.load();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF006B45);

    return MaterialApp(
      title: 'Kopi Pagi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: green,
          primary: green,
          secondary: const Color(0xFFD88948),
          tertiary: const Color(0xFFFFD84A),
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF202124),
          titleTextStyle: TextStyle(
            color: Color(0xFF202124),
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      home: AppShell(controller: controller),
    );
  }
}
