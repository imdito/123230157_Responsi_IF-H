import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/models/product_model.dart';
import '../../cart/controllers/cart_controller.dart';

class DetailPageController extends GetxController {
  late final Product product;
  var isInCart = false.obs;

  @override
  void onInit() {
    super.onInit();
    product = Get.arguments as Product;
    checkIfInCart();
  }

  Future<void> checkIfInCart() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> cartItems = prefs.getStringList('cart') ?? [];
    isInCart.value = cartItems.any((item) {
      final decoded = jsonDecode(item);
      return decoded['id'] == product.id;
    });
  }

  Future<void> toggleCart() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> cartItems = prefs.getStringList('cart') ?? [];

    if (isInCart.value) {
      cartItems.removeWhere((item) {
        final decoded = jsonDecode(item);
        return decoded['id'] == product.id;
      });
      isInCart.value = false;
    } else {
      cartItems.add(jsonEncode(product.toJson()));
      isInCart.value = true;
    }

    await prefs.setStringList('cart', cartItems);

    if (Get.isRegistered<CartController>()) {
      Get.find<CartController>().loadCartItems();
    }

    Get.snackbar(
      'Success',
      isInCart.value
          ? '${product.title} added to cart!'
          : '${product.title} removed from cart!',
      snackPosition: SnackPosition.TOP,
      backgroundColor: isInCart.value
          ? Colors.teal.withOpacity(0.9)
          : Colors.redAccent.withOpacity(0.9),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
    );
  }
}
