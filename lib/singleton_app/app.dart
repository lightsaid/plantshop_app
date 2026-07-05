import 'package:flutter/material.dart';
import 'package:plantshop_app/singleton_app/pages/counter_page.dart';
import 'package:plantshop_app/singleton_app/pages/home_page.dart';
import 'package:plantshop_app/singleton_app/pages/login_page.dart';
import 'package:plantshop_app/singleton_app/user_session.dart';

class SingletonApp extends StatelessWidget {
  const SingletonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "单例模式",
      // home: HomePage(),
      initialRoute: "/home",
      routes: {
        "/home": (context) => const HomePage(),
        "/login": (context) => const LoginPage(),
        "/counter": (context) => const CounterWidget(),
      },
    );
  }
}
