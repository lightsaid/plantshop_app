import 'package:flutter/material.dart';
import 'package:plantshop_app/singleton_app/user_session.dart';

class SingletonApp extends StatelessWidget {
  const SingletonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "单例模式",
    );
  }
}
