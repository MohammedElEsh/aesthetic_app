import 'package:dartz/dartz.dart';

import '../entities/product_entity.dart';
import '../../core/errors/failures.dart';

abstract class CartRepository {
  Future<Either<Failure, List<ProductEntity>>> getCartItems();
  
  Future<Either<Failure, List<ProductEntity>>> addToCart(ProductEntity product);
  
  Future<Either<Failure, List<ProductEntity>>> removeFromCart(String productId);
}