abstract class Failure {
  final String message;
  
  const Failure({required this.message});
}

class AuthFailure extends Failure {
  const AuthFailure({required String message}) : super(message: message);
}

class CartFailure extends Failure {
  const CartFailure({required String message}) : super(message: message);
}

class NetworkFailure extends Failure {
  const NetworkFailure({required String message}) : super(message: message);
}

class CacheFailure extends Failure {
  const CacheFailure({required String message}) : super(message: message);
}