import 'package:flutter/material.dart';
import 'package:plantshop_app/chestnuts_app/main_screen.dart';
import 'package:plantshop_app/chestnuts_app/pages/login_screen.dart';
import 'package:plantshop_app/podcast_app/podcast_screen.dart';

class PodcastApp extends StatefulWidget {
  const PodcastApp({super.key});

  @override
  State<PodcastApp> createState() => _State();
}

class _State extends State<PodcastApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Podcast App",
      home: PodcastScreen(),
    );
  }
}
