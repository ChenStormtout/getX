import 'package:get/get.dart';
import '../view/pages/product_page.dart';
import '../view/pages/cart_page.dart';
import '../controller/cart_controller.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.product;

  static final routes = [
    GetPage(
      name: AppRoutes.product,
      page: () => ProductPage(),
    ),
    GetPage(
      name: AppRoutes.cart,
      page: () => const CartPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CartController>(() => CartController());
      }),
    ),
  ];
}