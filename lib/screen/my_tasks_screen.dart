import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/providers/category_provider.dart';
import 'package:to_do/providers/task_provider.dart';
import 'package:to_do/screen/add_task_screen.dart';
import 'package:to_do/screen/my_day_screen.dart';
import 'package:to_do/screen/settings_screen.dart';
import 'package:to_do/widgets/category_filter_bar.dart';
import 'package:to_do/widgets/task_info/Task_body.dart';
import 'package:to_do/widgets/task_info/Tasks_Counter.dart';

class MyTasksScreen extends StatelessWidget {
  const MyTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.myTasks,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
            icon: const Icon(Icons.settings_outlined),
            tooltip: l10n.settings,
          ),
        ],
      ),
      floatingActionButton: _buildFAB(context, colorScheme),
      body: Consumer2<TaskProvider, CategoryProvider>(
        builder: (context, taskProvider, categoryProvider, child) {
          final allTasks = taskProvider.tasks;

          // Filter tasks by selected category
          final tasks = categoryProvider.selectedCategoryId == null
              ? allTasks
              : allTasks
                    .where(
                      (task) =>
                          task.categoryId ==
                          categoryProvider.selectedCategoryId,
                    )
                    .toList();

          // Count today's tasks
          final now = DateTime.now();
          final today = DateTime(now.year, now.month, now.day);
          final todayTasks = tasks.where((task) {
            final taskDate = DateTime(
              task.date.year,
              task.date.month,
              task.date.day,
            );
            return taskDate.isAtSameMomentAs(today);
          }).toList();

          return Column(
            children: [
              TasksCounter(tasks: allTasks),

              // My Day Card
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: _buildMyDayCard(
                  context: context,
                  l10n: l10n,
                  colorScheme: colorScheme,
                  isDark: isDark,
                  now: now,
                  todayTasksCount: todayTasks.length,
                ),
              ),

              // Category Filter
              if (categoryProvider.categories.isNotEmpty) ...[
                const SizedBox(height: 8),
                CategoryFilterBar(
                  categories: categoryProvider.categories,
                  selectedCategoryId: categoryProvider.selectedCategoryId,
                  onCategorySelected: (id) {
                    categoryProvider.selectCategory(id);
                  },
                ),
              ],

              const SizedBox(height: 10),

              if (tasks.isEmpty)
                _buildEmptyState(context, l10n)
              else
                Expanded(child: TaskBody(tasks: tasks)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFAB(BuildContext context, ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [colorScheme.primary, colorScheme.primary.withBlue(255)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.4),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    const AddTasksButton(),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                      return SlideTransition(
                        position:
                            Tween<Offset>(
                              begin: const Offset(0, 1),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutCubic,
                              ),
                            ),
                        child: child,
                      );
                    },
                transitionDuration: const Duration(milliseconds: 300),
              ),
            );
          },
          child: Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            child: const Icon(Icons.add_rounded, size: 32, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildMyDayCard({
    required BuildContext context,
    required AppLocalizations l10n,
    required ColorScheme colorScheme,
    required bool isDark,
    required DateTime now,
    required int todayTasksCount,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const MyDayScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [const Color(0xFF1E2746), const Color(0xFF161B22)]
                : [
                    const Color(0xFF667EEA).withValues(alpha: 0.15),
                    const Color(0xFF764BA2).withValues(alpha: 0.15),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.1)
                : colorScheme.primary.withValues(alpha: 0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withOpacity(isDark ? 0.1 : 0.08),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [const Color(0xFFFFB347), const Color(0xFFFFCC33)],
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFB347).withValues(alpha: 0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.wb_sunny_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.myDay,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('EEEE, MMMM d').format(now),
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                '$todayTasksCount',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right_rounded,
              color: isDark ? Colors.grey[500] : Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n) {
    const double imageOffsetX =
        20; // Positive: move right, Negative: move left.

    return Expanded(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isCompactHeight = constraints.maxHeight < 360;
          final double imageSize = isCompactHeight ? 150 : 220;
          final double imageTextSpacing = isCompactHeight ? 8 : 16;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Transform.translate(
                      offset: const Offset(imageOffsetX, 0),
                      child: SizedBox(
                        width: imageSize,
                        height: imageSize,
                        child: Image.asset(
                          'assets/images/NoTask.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(height: imageTextSpacing),
                    Text(
                      l10n.noTasksYet,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.startAddingTasks,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
