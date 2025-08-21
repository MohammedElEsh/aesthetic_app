import 'package:flutter/material.dart';

import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/add_to_cart.dart';
import '../../domain/usecases/remove_from_cart.dart';

class CartProvider extends ChangeNotifier {
  final AddToCart addToCartUseCase;
  final RemoveFromCart removeFromCartUseCase;

  CartProvider({
    required this.addToCartUseCase,
    required this.removeFromCartUseCase,
  });

  bool _isLoading = false;
  List<ProductEntity> _cartItems = [];
  String? _errorMessage;

  bool get isLoading => _isLoading;
  List<ProductEntity> get cartItems => _cartItems;
  String? get errorMessage => _errorMessage;
  int get itemCount => _cartItems.length;
  double get totalPrice => _cartItems.fold(0, (sum, item) => sum + item.price);

  Future<void> loadCartItems() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // In a real app, we would fetch cart items from a repository
    // For now, we'll just simulate a delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addItemToCart(ProductEntity product) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await addToCartUseCase(product);

    return result.fold(
      (failure) {
        _errorMessage = failure.message;
        _isLoading = false;
        notifyListeners();
        return false;
      },
      (updatedCart) {
        _cartItems = updatedCart;
        _isLoading = false;
        notifyListeners();
        return true;
      },
    );
  }

  Future<bool> removeItemFromCart(String productId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await removeFromCartUseCase(productId);

    return result.fold(
      (failure) {
        _errorMessage = failure.message;
        _isLoading = false;
        notifyListeners();
        return false;
      },
      (updatedCart) {
        _cartItems = updatedCart;
        _isLoading = false;
        notifyListeners();
        return true;
      },
    );
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearCart() {
    _cartItems = [];
    notifyListeners();
  }
}