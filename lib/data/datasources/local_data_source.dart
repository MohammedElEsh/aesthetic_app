import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';
import '../../core/utils/constants.dart';
import '../../domain/entities/user_entity.dart';
import '../models/product_model.dart';

abstract class LocalDataSource {
  Future<Either<Failure, UserEntity>> signIn(String email, String password);
  Future<Either<Failure, UserEntity>> signUp(String fullName, String email, String password);
  Future<Either<Failure, List<ProductModel>>> getProducts();
  Future<Either<Failure, List<ProductModel>>> getOffers();
  Future<Either<Failure, List<ProductModel>>> getCartItems();
  Future<Either<Failure, List<ProductModel>>> addToCart(ProductModel product);
  Future<Either<Failure, List<ProductModel>>> removeFromCart(String productId);
}

class LocalDataSourceImpl implements LocalDataSource {
  // Mock data for cart items
  final List<ProductModel> _cartItems = [];
  
  @override
  Future<Either<Failure, UserEntity>> signIn(String email, String password) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));
      
      // Simple validation
      if (email.contains('@') && password.length >= 6) {
        return Right(
          UserEntity(
            id: '1',
            fullName: 'Test User',
            email: email,
          ),
        );
      } else {
        return Left(
          const AuthFailure(message: 'Invalid email or password'),
        );
      }
    } catch (e) {
      return Left(
        AuthFailure(message: e.toString()),
      );
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signUp(String fullName, String email, String password) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));
      
      // Simple validation
      if (fullName.isNotEmpty && email.contains('@') && password.length >= 6) {
        return Right(
          UserEntity(
            id: '1',
            fullName: fullName,
            email: email,
          ),
        );
      } else {
        return Left(
          const AuthFailure(message: 'Invalid input data'),
        );
      }
    } catch (e) {
      return Left(
        AuthFailure(message: e.toString()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> getProducts() async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      final products = Constants.mockProducts
          .map((json) => ProductModel.fromJson(json))
          .toList();
      
      return Right(products);
    } catch (e) {
      return Left(
        CacheFailure(message: e.toString()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> getOffers() async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      final offers = Constants.mockOffers
          .map((json) => ProductModel.fromJson(json))
          .toList();
      
      return Right(offers);
    } catch (e) {
      return Left(
        CacheFailure(message: e.toString()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> getCartItems() async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 300));
      
      return Right(_cartItems);
    } catch (e) {
      return Left(
        CacheFailure(message: e.toString()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> addToCart(ProductModel product) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 300));
      
      // Check if product already exists in cart
      if (!_cartItems.any((item) => item.id == product.id)) {
        _cartItems.add(product);
      }
      
      return Right(_cartItems);
    } catch (e) {
      return Left(
        CartFailure(message: e.toString()),
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductModel>>> removeFromCart(String productId) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 300));
      
      _cartItems.removeWhere((item) => item.id == productId);
      
      return Right(_cartItems);
    } catch (e) {
      return Left(
        CartFailure(message: e.toString()),
      );
    }
  }
}