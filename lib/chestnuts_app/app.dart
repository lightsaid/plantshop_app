import 'package:flutter/material.dart';
import 'package:plantshop_app/chestnuts_app/main_screen.dart';
import 'package:plantshop_app/chestnuts_app/pages/login_screen.dart';

class ChestnutsApp extends StatefulWidget {
  const ChestnutsApp({super.key});

  @override
  State<ChestnutsApp> createState() => _State();
}

class _State extends State<ChestnutsApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "举个栗子",
      initialRoute: "/main",
      routes: {
        "/main": (context) => const MainScreen(),
        "/login": (context) => const LoginScreen(),
      },
    );
  }
}
