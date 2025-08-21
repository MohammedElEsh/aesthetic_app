import 'package:get_it/get_it.dart';

import '../../data/datasources/local_data_source.dart';
import '../../data/repositories_impl/auth_repository_impl.dart';
import '../../data/repositories_impl/cart_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/usecases/add_to_cart.dart';
import '../../domain/usecases/remove_from_cart.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_up.dart';
import '../../presentation/providers/auth_provider.dart';
import '../../presentation/providers/cart_provider.dart';
import '../../presentation/providers/language_provider.dart';

final getIt = GetIt.instance;

Future<void> initDependencies() async {
  // Data sources
  getIt.registerLazySingleton<LocalDataSource>(
    () => LocalDataSourceImpl(),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(localDataSource: getIt()),
  );
  
  getIt.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(localDataSource: getIt()),
  );

  // Use cases
  getIt.registerLazySingleton(() => SignIn(getIt()));
  getIt.registerLazySingleton(() => SignUp(getIt()));
  getIt.registerLazySingleton(() => AddToCart(getIt()));
  getIt.registerLazySingleton(() => RemoveFromCart(getIt()));

  // Providers
  getIt.registerFactory(
    () => AuthProvider(
      signIn: getIt(),
      signUp: getIt(),
    ),
  );
  
  getIt.registerFactory(
    () => CartProvider(
      addToCartUseCase: getIt(),
      removeFromCartUseCase: getIt(),
    ),
  );
  
  getIt.registerFactory(
    () => LanguageProvider(),
  );
}