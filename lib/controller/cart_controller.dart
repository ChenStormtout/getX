import 'package:get/get.dart';
import '../model/product.dart';

class CartController extends GetxController {
  final RxList<Product> _cartItems = <Product>[].obs;

  List<Product> get cartItems => _cartItems;

  void addToCart(Product product) {
    _cartItems.add(product);
    Get.snackbar(
      "Berhasil",
      "${product.title} ditambahkan ke keranjang!",
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void removeFromCart(int index) {
    String title = _cartItems[index].title;
    _cartItems.removeAt(index);
    Get.snackbar(
      "Dihapus",
      "$title telah dikeluarkan dari keranjang.",
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  double get totalPrice {
    return _cartItems.fold(0, (sum, item) => sum + item.price);
  }

  int get itemCount => _cartItems.length;
}