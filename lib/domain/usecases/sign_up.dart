import 'package:dartz/dartz.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';
import '../../core/errors/failures.dart';

class SignUp {
  final AuthRepository repository;

  SignUp(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String fullName,
    required String email,
    required String password,
  }) async {
    return await repository.signUp(
      fullName: fullName,
      email: email,
      password: password,
    );
  }
}