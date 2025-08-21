import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/local_data_source.dart';
import '../models/product_model.dart';

class CartRepositoryImpl implements CartRepository {
  final LocalDataSource localDataSource;

  CartRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<ProductEntity>>> getCartItems() async {
    return await localDataSource.getCartItems();
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> addToCart(ProductEntity product) async {
    // Convert ProductEntity to ProductModel
    final productModel = ProductModel(
      id: product.id,
      title: product.title,
      description: product.description,
      price: product.price,
      imageUrl: product.imageUrl,
      isLocal: product.isLocal
    );
    return await localDataSource.addToCart(productModel);
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> removeFromCart(String productId) async {
    return await localDataSource.removeFromCart(productId);
  }
}