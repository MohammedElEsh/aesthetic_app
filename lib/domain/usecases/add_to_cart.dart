import 'package:dartz/dartz.dart';

import '../entities/product_entity.dart';
import '../repositories/cart_repository.dart';
import '../../core/errors/failures.dart';

class AddToCart {
  final CartRepository repository;

  AddToCart(this.repository);

  Future<Either<Failure, List<ProductEntity>>> call(ProductEntity product) async {
    return await repository.addToCart(product);
  }
}