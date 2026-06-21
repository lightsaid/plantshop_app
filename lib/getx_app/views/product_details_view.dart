import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plantshop_app/getx_app/controllers/cart_controller.dart';
import 'package:plantshop_app/getx_app/models/product_model.dart';
import 'package:plantshop_app/getx_app/routes/app_pages.dart';
import 'package:plantshop_app/getx_app/views/cart_view.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductModel product = Get.arguments;
    final CartController cartController = Get.find<CartController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          IconButton(
              onPressed: () {
                Get.toNamed(Routes.CART);
                // NOTE:
                // Get.offAllNamed(Routes.CART);
                // Get.offNamed(Routes.CART); // 关闭当前页面，跳到指定页
                // Get.off(CartView());
              },
              icon: const Icon(Icons.shopping_cart))
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              product.name,
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            Text(
              "\$${product.price}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                cartController.addCart(product);

                Get.snackbar(
                    "Added to Cart", '${product.name} added to your cart.');
              },
              child: const Text('Add to Cart'),
            ),
          ],
        ),
      ),
    );
  }
}
