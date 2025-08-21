import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'core/di/injection.dart';
import 'core/utils/app_routes.dart';
import 'core/utils/app_theme.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/cart_provider.dart';
import 'presentation/providers/language_provider.dart';
import 'l10n/app_localizations.dart';

class AestheticApp extends StatelessWidget {
  const AestheticApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => getIt<AuthProvider>()),
        ChangeNotifierProvider(create: (_) => getIt<CartProvider>()),
        ChangeNotifierProvider(create: (_) => getIt<LanguageProvider>()),
      ],
      child: Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) => MaterialApp(
        title: 'Aesthetic Flow Shop',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.welcome,
        onGenerateRoute: AppRoutes.generateRoute,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'), // English
          Locale('ar'), // Arabic
        ],
        locale: languageProvider.currentLocale,
      ),
      ),
    );
  }
}