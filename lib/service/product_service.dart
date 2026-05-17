import 'dart:convert';
import '../model/product.dart';
import 'package:http/http.dart' as http;

class ProductService {
  final Uri _url = Uri.parse("https://dummyjson.com/products");

  Future<List<Product>> fetchProducts() async {
    final response = await http.get(_url);
    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      final List<dynamic> products = result['products'];
      return products.map((product) => Product.fromJson(product)).toList();
    } else {
      throw Exception("Gagal mengambil data dari server");
    }
  }
}