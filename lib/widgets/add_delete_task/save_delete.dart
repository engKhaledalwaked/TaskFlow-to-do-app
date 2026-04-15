import 'package:flutter/material.dart';
import 'package:to_do/l10n/app_localizations.dart';

class DeleteTaskButton extends StatefulWidget {
  const DeleteTaskButton({super.key, required this.OnDeletePressed});

  final VoidCallback OnDeletePressed;

  @override
  State<DeleteTaskButton> createState() => _DeleteTaskButtonState();
}

class _DeleteTaskButtonState extends State<DeleteTaskButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Align(
      alignment: Alignment.bottomLeft,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.OnDeletePressed,
        child: AnimatedScale(
          scale: _isPressed ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            height: 60,
            width: 130,
            decoration: BoxDecoration(
              color: _isPressed ? Colors.grey[100] : colorScheme.surface,
              border: Border.all(width: 2, color: Colors.grey.shade600),
              borderRadius: BorderRadius.circular(10),
              boxShadow: _isPressed
                  ? []
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Center(
              child: Text(
                l10n.delete,
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SaveUpdateButton extends StatefulWidget {
  const SaveUpdateButton({super.key, required this.OnUpdatePressed});

  final VoidCallback OnUpdatePressed;

  @override
  State<SaveUpdateButton> createState() => _SaveUpdateButtonState();
}

class _SaveUpdateButtonState extends State<SaveUpdateButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Align(
      alignment: Alignment.bottomRight,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.OnUpdatePressed,
        child: AnimatedScale(
          scale: _isPressed ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            height: 60,
            width: 130,
            decoration: BoxDecoration(
              color: _isPressed
                  ? colorScheme.primary.withValues(alpha: 0.8)
                  : colorScheme.primary,
              borderRadius: BorderRadius.circular(10),
              boxShadow: _isPressed
                  ? []
                  : [
                      BoxShadow(
                        color: colorScheme.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Center(
              child: Text(
                l10n.save,
                style: TextStyle(
                  color: colorScheme.onPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SaveTaskButton extends StatefulWidget {
  const SaveTaskButton({super.key, required this.OnPressed});
  final VoidCallback OnPressed;

  @override
  State<SaveTaskButton> createState() => _SaveTaskButtonState();
}

class _SaveTaskButtonState extends State<SaveTaskButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Align(
      alignment: Alignment.bottomRight,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.OnPressed,
        child: AnimatedScale(
          scale: _isPressed ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            height: 60,
            width: 130,
            decoration: BoxDecoration(
              color: _isPressed
                  ? colorScheme.primary.withValues(alpha: 0.8)
                  : colorScheme.primary,
              borderRadius: BorderRadius.circular(10),
              boxShadow: _isPressed
                  ? []
                  : [
                      BoxShadow(
                        color: colorScheme.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Center(
              child: Text(
                l10n.save,
                style: TextStyle(
                  color: colorScheme.onPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CancelTaskButton extends StatefulWidget {
  const CancelTaskButton({super.key});

  @override
  State<CancelTaskButton> createState() => _CancelTaskButtonState();
}

class _CancelTaskButtonState extends State<CancelTaskButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Align(
      alignment: Alignment.bottomLeft,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: () => Navigator.pop(context),
        child: AnimatedScale(
          scale: _isPressed ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            height: 60,
            width: 130,
            decoration: BoxDecoration(
              color: _isPressed ? Colors.grey[100] : colorScheme.surface,
              border: Border.all(width: 2, color: Colors.grey.shade600),
              borderRadius: BorderRadius.circular(10),
              boxShadow: _isPressed
                  ? []
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Center(
              child: Text(
                l10n.cancel,
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
