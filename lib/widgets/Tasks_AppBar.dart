import 'package:flutter/material.dart';
import 'package:to_do/widgets/delete_all_tasks.dart'
    show showDeleteAllTasksDialog;

AppBar TasksAppBar(BuildContext context) {
  return AppBar(
    leading: Builder(
      builder: (context) => IconButton(
        onPressed: () {
          Scaffold.of(context).openDrawer();
        },
        icon: const Icon(Icons.menu, size: 40),
      ),
    ),
    actions: [
      IconButton(
        onPressed: () {
          showDeleteAllTasksDialog(context);
        },
        icon: const Icon(Icons.delete_outline, size: 40),
      ),
    ],
  );
}
