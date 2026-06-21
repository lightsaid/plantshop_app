import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plantshop_app/getx_app/controllers/cart_controller.dart';
import 'package:plantshop_app/getx_app/routes/app_pages.dart';

class CartView extends StatelessWidget {
  CartView({super.key});

  final CartController controller = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              return ListView.builder(
                itemCount: controller.cartItems.length,
                itemBuilder: (context, index) {
                  final product = controller.cartItems[index];
                  return ListTile(
                    title: Text(product.name),
                    subtitle: Text("\$${product.price}"),
                    trailing: IconButton(
                      onPressed: () {
                        controller.removeFromCart(product);
                      },
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                  );
                },
              );
            }),
          ),
          Obx(() {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Total: \$${controller.totalAmount.value.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 20),
              ),
            );
          }),
          Container(
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            child: ElevatedButton(
              onPressed: () {
                Get.toNamed(Routes.CHECKOUT);
              },
              child: const Text('to checkout'),
            ),
          ),
        ],
      ),
    );
  }
}
