import 'package:get/get.dart';
import 'package:plantshop_app/getx_app/controllers/cart_controller.dart';

class Cartbinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CartController());
  }
}
