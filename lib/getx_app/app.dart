import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plantshop_app/getx_app/routes/app_pages.dart';

class GexDemoApp extends StatelessWidget {
  const GexDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    // NOTE: 使用 GetMaterialApp 替换 MaterialApp，接管路由
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Getx App",
      initialRoute: Routes.PRODUCT,
      getPages: AppPages.routes,
    );
  }
}
