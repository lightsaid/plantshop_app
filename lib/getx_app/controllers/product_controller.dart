import 'package:get/get.dart';
import 'package:plantshop_app/getx_app/models/product_model.dart';

class ProductController extends GetxController {
  var products = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // 使用方法通常不用 .value
    products.addAll([
      ProductModel(name: 'IPhone 18 Pro', price: 1099.0),
      ProductModel(name: 'MacBook Air', price: 999.0),
      ProductModel(name: 'Apple Watch SE3', price: 249.0),
    ]);
  }
}
