import '../../domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required String id,
    required String title,
    required String description,
    required double price,
    required String imageUrl,
    required bool isLocal,
  }) : super(
          id: id,
          title: title,
          description: description,
          price: price,
          imageUrl: imageUrl,
          isLocal: isLocal,
        );

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: (json['price'] is int)
          ? (json['price'] as int).toDouble()
          : json['price'],
      imageUrl: json['imageUrl'],
      isLocal: json['isLocal'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'isLocal': isLocal,
    };
  }
}