import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../data/models/product_model.dart';

class HomePageController extends GetxController {
  var products = <Product>[].obs;
  var categories = <String>[].obs;
  var selectedCategory = 'All'.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchProducts();
  }

  Future<void> fetchCategories() async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products/category-list'),
      );
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        categories.value = ['All', ...data.map((e) => e.toString())];
      }
    } catch (e) {
      print('Error fetching categories: $e');
    }
  }

  Future<void> fetchProducts() async {
    isLoading.value = true;

    String urlString = 'https://dummyjson.com/products';
    if (selectedCategory.value != 'All') {
      urlString =
          'https://dummyjson.com/products/category/${selectedCategory.value}';
    }

    try {
      final response = await http.get(
        Uri.parse(urlString),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded is Map && decoded['products'] != null) {
          products.value = (decoded['products'] as List)
              .map((e) => Product.fromJson(e))
              .toList();
        }
      }
    } catch (e) {
      print('Fetch error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void changeCategory(String category) {
    selectedCategory.value = category;
    fetchProducts();
  }
}
