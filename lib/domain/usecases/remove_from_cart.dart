import 'package:dartz/dartz.dart';

import '../entities/product_entity.dart';
import '../repositories/cart_repository.dart';
import '../../core/errors/failures.dart';

class RemoveFromCart {
  final CartRepository repository;

  RemoveFromCart(this.repository);

  Future<Either<Failure, List<ProductEntity>>> call(String productId) async {
    return await repository.removeFromCart(productId);
  }
}