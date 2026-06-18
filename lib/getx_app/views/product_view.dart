import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plantshop_app/getx_app/controllers/product_controller.dart';
import 'package:plantshop_app/getx_app/routes/app_pages.dart';

class ProductView extends StatelessWidget {
  ProductView({super.key});

  // 创建一个getx controller实例
  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product List"),
      ),
      body: Obx(() {
        return ListView.builder(
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return ListTile(
              title: Text(product.name),
              subtitle: Text("\$${product.price}"),
              onTap: () {
                Get.toNamed(Routes.PRODUCT_DETAILS, arguments: product);
              },
            );
          },
        );
      }),
    );
  }
}
