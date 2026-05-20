import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/models/product_model.dart';

class CartController extends GetxController {
  RxList<Product> cartItems = <Product>[].obs;
  RxDouble totalPrice = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    loadCartItems();
  }

  Future<void> loadCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> cartItemsJson = prefs.getStringList('cart') ?? [];

    cartItems.value = cartItemsJson
        .map((item) => Product.fromJson(jsonDecode(item)))
        .toList();

    calculateTotal();
  }

  void calculateTotal() {
    double total = 0.0;
    for (var item in cartItems) {
      total += item.price ?? 0.0;
    }
    totalPrice.value = total;
  }

  Future<void> removeFromCart(int index) async {
    cartItems.removeAt(index);
    final prefs = await SharedPreferences.getInstance();
    final List<String> updatedCartString = cartItems
        .map((item) => jsonEncode(item.toJson()))
        .toList();
    await prefs.setStringList('cart', updatedCartString);
    calculateTotal();
  }
}
