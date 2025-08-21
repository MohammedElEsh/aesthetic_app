import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../providers/language_provider.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? additionalActions;
  final bool automaticallyImplyLeading;
  final Widget? leading;
  final VoidCallback? onLeadingPressed;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.additionalActions,
    this.automaticallyImplyLeading = true,
    this.leading,
    this.onLeadingPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final languageProvider = Provider.of<LanguageProvider>(context);
    
    return AppBar(
      title: Text(title),
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading: leading != null
          ? IconButton(
              icon: leading!,
              onPressed: onLeadingPressed,
            )
          : null,
      actions: [
        // Language toggle button
        IconButton(
          icon: const Icon(Icons.language),
          tooltip: localizations.toggleLanguage,
          onPressed: () {
            languageProvider.toggleLanguage();
          },
        ),
        // Additional actions provided by the screen
        if (additionalActions != null) ...additionalActions!,
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}