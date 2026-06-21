import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plantshop_app/getx_app/controllers/cart_controller.dart';
import 'package:plantshop_app/getx_app/controllers/product_controller.dart';
import 'package:plantshop_app/getx_app/routes/app_pages.dart';
import 'package:plantshop_app/getx_app/views/product_details_view.dart';

class ProductView extends StatelessWidget {
  ProductView({super.key});

  // Get.put 创建一个getx controller实例
  // 这里不用创建实例，已经创建ProductBindings，在路由中注入了
  // final ProductController controller = Get.put(ProductController());
  // final cartController = Get.put(CartController()); // 初始化一下
  final ProductController controller = Get.find<ProductController>();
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
                // NOTE:
                // Get.to(ProductDetailsView(), arguments: product); // 和 Get.toNamed
                // Get.offNamed(Routes.PRODUCT_DETAILS, arguments: product); 和 Get.off 一样，关闭当前页面
                // Get.offAllNamed(Routes.PRODUCT_DETAILS, arguments: product); // 关闭全部页面跳到新页面
              },
            );
          },
        );
      }),
    );
  }
}
