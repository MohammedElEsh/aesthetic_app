import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

import '../../core/utils/app_routes.dart';
import '../widgets/custom_app_bar.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;
    
    return Scaffold(
      appBar: CustomAppBar(
        title: localizations.appTitle,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: Image.asset(
                      'assets/images/welcome_image.png',
                      height: size.height * 0.4,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: size.height * 0.4,
                        color: Colors.grey[200],
                        child: const Center(
                          child: Icon(Icons.image, size: 80, color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Image.network(
                      'https://picsum.photos/500/500',
                      height: size.height * 0.4,
                      fit: BoxFit.contain,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          height: size.height * 0.4,
                          color: Colors.grey[200],
                          child: Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: size.height * 0.4,
                        color: Colors.grey[200],
                        child: const Center(
                          child: Icon(Icons.error, size: 80, color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Text(
                localizations.appTitle,
                style: const TextStyle(
                  fontFamily: 'Suwannaphum-Regular',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                localizations.welcomeMessage,
                style: const TextStyle(
                  fontFamily: 'Suwannaphum-Regular',
                  fontSize: 18,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.signIn),
                child: Text(localizations.signIn),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.signUp),
                child: Text(localizations.signUp),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}