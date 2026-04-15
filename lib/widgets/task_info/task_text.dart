import 'package:flutter/material.dart';
import 'package:to_do/l10n/app_localizations.dart';

class FirstText extends StatelessWidget {
  const FirstText({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Text(
      l10n.enterTitle,
      style: TextStyle(
        fontSize: 17,
        color: Colors.grey[400],
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class SecText extends StatelessWidget {
  const SecText({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Text(
      l10n.enterDescription,
      style: TextStyle(
        fontSize: 17,
        color: Colors.grey[400],
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class UpdateText extends StatelessWidget {
  const UpdateText({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 1,
            width: 40,
            color: isDark ? Colors.grey[600] : Colors.grey,
          ),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.only(right: 8, left: 8),
              child: Text(
                l10n.updateTask,
                style: TextStyle(
                  fontSize: 32,
                  color: isDark ? Colors.white : Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Container(
            height: 1,
            width: 40,
            color: isDark ? Colors.grey[600] : Colors.grey,
          ),
        ],
      ),
    );
  }
}

class AddText extends StatelessWidget {
  const AddText({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 1,
            width: 50,
            color: isDark ? Colors.grey[600] : Colors.grey,
          ),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.only(right: 8, left: 8),
              child: Text(
                l10n.addTask,
                style: TextStyle(
                  fontSize: 32,
                  color: isDark ? Colors.white : Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Container(
            height: 1,
            width: 50,
            color: isDark ? Colors.grey[600] : Colors.grey,
          ),
        ],
      ),
    );
  }
}
