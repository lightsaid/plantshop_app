import 'package:get/get.dart';
import 'package:plantshop_app/getx_app/controllers/cart_controller.dart';
import 'package:plantshop_app/getx_app/controllers/product_controller.dart';

class Productbinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProductController());
    Get.lazyPut(() => CartController());
  }
}
