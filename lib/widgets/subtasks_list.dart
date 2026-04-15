import 'package:flutter/material.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/models/task.dart';

class SubtasksList extends StatelessWidget {
  const SubtasksList({
    super.key,
    required this.subtasks,
    required this.onToggle,
    required this.onDelete,
    required this.onAdd,
  });

  final List<SubTask> subtasks;
  final Function(SubTask) onToggle;
  final Function(SubTask) onDelete;
  final Function(String) onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;
    final controller = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.checklist, color: colorScheme.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  l10n.subtasks,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),
            if (subtasks.isNotEmpty)
              Text(
                '${subtasks.where((s) => s.done).length}/${subtasks.length}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),

        // Subtasks list
        ...subtasks.map(
          (subtask) => _buildSubtaskItem(context, subtask, isDark, colorScheme),
        ),

        // Add subtask field
        Container(
          margin: const EdgeInsets.only(top: 8),
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[850] : Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              Icon(Icons.add, color: Colors.grey[500], size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: l10n.addSubtask,
                    hintStyle: TextStyle(color: Colors.grey[500]),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onSubmitted: (value) {
                    if (value.trim().isNotEmpty) {
                      onAdd(value.trim());
                      controller.clear();
                    }
                  },
                ),
              ),
              IconButton(
                onPressed: () {
                  if (controller.text.trim().isNotEmpty) {
                    onAdd(controller.text.trim());
                    controller.clear();
                  }
                },
                icon: Icon(Icons.send, color: colorScheme.primary, size: 20),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubtaskItem(
    BuildContext context,
    SubTask subtask,
    bool isDark,
    ColorScheme colorScheme,
  ) {
    return Dismissible(
      key: Key(subtask.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(subtask),
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 16),
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: Colors.red[400],
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.delete, color: Colors.white, size: 20),
      ),
      child: GestureDetector(
        onTap: () => onToggle(subtask),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsetsDirectional.only(
            start: 12,
            top: 6,
            bottom: 6,
            end: 4,
          ),
          decoration: BoxDecoration(
            color: subtask.done
                ? (isDark ? Colors.grey[800] : Colors.grey[200])
                : (isDark ? Colors.grey[850] : Colors.white),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
            ),
          ),
          child: Row(
            children: [
              // Checkbox
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: subtask.done
                      ? colorScheme.primary
                      : Colors.transparent,
                  border: Border.all(
                    color: subtask.done ? colorScheme.primary : Colors.grey,
                    width: 2,
                  ),
                ),
                child: subtask.done
                    ? const Icon(Icons.check, color: Colors.white, size: 14)
                    : null,
              ),
              const SizedBox(width: 12),
              // Title
              Expanded(
                child: Text(
                  subtask.title,
                  style: TextStyle(
                    fontSize: 14,
                    decoration: subtask.done
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: subtask.done
                        ? Colors.grey
                        : (isDark ? Colors.white : Colors.black),
                  ),
                ),
              ),
              // Delete button
              IconButton(
                onPressed: () => onDelete(subtask),
                icon: Icon(
                  Icons.close_rounded,
                  color: Colors.grey[500],
                  size: 18,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                splashRadius: 16,
                tooltip: 'Delete',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
