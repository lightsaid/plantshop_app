import "package:get/get.dart";
import "package:plantshop_app/getx_app/bindings/CartBinding.dart";
import "package:plantshop_app/getx_app/bindings/ProductBinding.dart";
import "package:plantshop_app/getx_app/views/cart_view.dart";
import "package:plantshop_app/getx_app/views/checkout_view.dart";

import "../views/product_details_view.dart";
import "../views/product_view.dart";

part 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.PRODUCT,
      page: () => ProductView(),
      binding: Productbinding(),
    ),
    GetPage(
      name: Routes.PRODUCT_DETAILS,
      page: () => const ProductDetailsView(),
      binding: Cartbinding(),
    ),
    GetPage(
      name: Routes.CART,
      page: () => CartView(),
    ),
    GetPage(
      name: Routes.CHECKOUT,
      page: () => const CheckoutView(),
    ),
  ];
}
