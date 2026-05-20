class Product {
  int? id;
  String? title;
  String? description;
  double? price;
  String? thumbnail;

  Product({this.id, this.title, this.description, this.price, this.thumbnail});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    price = json['price'] != null ? (json['price'] as num).toDouble() : null;
    thumbnail = json['thumbnail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['price'] = price;
    data['thumbnail'] = thumbnail;
    return data;
  }
}
