import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:plantshop_app/chestnuts_app/app.dart';
import 'package:plantshop_app/getx_app/app.dart';
import 'package:plantshop_app/podcast_app/app.dart';
import 'package:plantshop_app/singleton_app/app.dart';

import 'pages/home_page.dart';

void main() {
  int x = 4;
  switch (x) {
    case 0:
      runApp(const GexDemoApp());
      break;
    case 1:
      runApp(const MyApp());
      break;
    case 2:
      runApp(const SingletonApp());
      break;
    case 3:
      runApp(const ChestnutsApp());
      break;
    case 4:
      runApp(const PodcastApp());
      break;
    default:
      runApp(const MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shop App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
        textTheme: GoogleFonts.mulishTextTheme(),
      ),
      home: const HomePage(),
    );
  }
}
