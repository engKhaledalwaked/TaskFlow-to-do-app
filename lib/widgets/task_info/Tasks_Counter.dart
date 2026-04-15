import 'package:flutter/material.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/models/task.dart';

class TasksCounter extends StatelessWidget {
  const TasksCounter({super.key, required this.tasks});

  final List<Task> tasks;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    int totalTasks = tasks.length;
    int doneTasks = tasks.where((task) => task.done).length;
    double progress = totalTasks == 0 ? 0 : doneTasks / totalTasks;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: SizedBox(
                width: 25,
                height: 25,
                child: CircularProgressIndicator(
                  backgroundColor: Colors.grey[400],
                  valueColor: AlwaysStoppedAnimation(colorScheme.primary),
                  value: progress,
                ),
              ),
            ),
            const SizedBox(width: 20),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 45),
              child: Text(
                l10n.myTasks,
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 130),
          child: Text(
            l10n.tasksCounter(doneTasks, totalTasks),
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[400],
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 100),
          child: Divider(color: isDark ? Colors.grey[600] : Colors.grey[300]),
        ),
      ],
    );
  }
}
