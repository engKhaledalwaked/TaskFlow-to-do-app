import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:to_do/models/category.dart';
import 'package:to_do/models/task.dart';
import 'package:to_do/providers/task_provider.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({super.key, required this.task, this.category});

  final Task task;
  final Category? category;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    if (widget.task.done) {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap() async {
    if (widget.task.done) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    await context.read<TaskProvider>().toggleTaskDone(widget.task);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: widget.task.done
                  ? colorScheme.secondary
                  : colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Priority indicator bar - adapts to RTL
                PositionedDirectional(
                  start: 0,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 5,
                    decoration: BoxDecoration(
                      color: Color(widget.task.priorityColor),
                      borderRadius: BorderRadiusDirectional.only(
                        topStart: const Radius.circular(10),
                        bottomStart: const Radius.circular(10),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 15, top: 20),
                  child: GestureDetector(
                    onTap: _onTap,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: widget.task.done
                            ? colorScheme.primary
                            : colorScheme.surface,
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: 2,
                          color: widget.task.done
                              ? colorScheme.primary
                              : Colors.grey,
                        ),
                      ),
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: widget.task.done ? 1.0 : 0.0,
                        child: Icon(
                          Icons.check,
                          color: colorScheme.onPrimary,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    start: 60,
                    top: 15,
                    end: 20,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: widget.task.done
                                ? colorScheme.primary
                                : (isDark ? Colors.white : Colors.black),
                            decoration: widget.task.done
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            decorationColor: colorScheme.primary,
                            decorationThickness: 2.5,
                          ),
                          child: Text(widget.task.title),
                        ),
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            color: widget.task.done
                                ? colorScheme.primary
                                : Colors.grey,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            decoration: widget.task.done
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            decorationColor: colorScheme.primary,
                            decorationThickness: 2.5,
                          ),
                          child: Text(widget.task.description),
                        ),
                        // Subtasks progress indicator
                        if (widget.task.subtasks.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.checklist,
                                  size: 14,
                                  color: Colors.grey[500],
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${widget.task.completedSubtasks}/${widget.task.subtasks.length}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[500],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: LinearProgressIndicator(
                                      value: widget.task.subtaskProgress,
                                      minHeight: 4,
                                      backgroundColor: Colors.grey[300],
                                      valueColor: AlwaysStoppedAnimation(
                                        colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        // Recurrence indicator
                        if (widget.task.isRecurring)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.repeat,
                                  size: 14,
                                  color: colorScheme.primary,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  widget.task.recurrenceLabel,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Category indicator
                        if (widget.category != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Row(
                              children: [
                                Icon(
                                  widget.category!.icon,
                                  size: 14,
                                  color: widget.category!.color,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  widget.category!.name,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: widget.category!.color,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(end: 25, top: 95),
                  child: Align(
                    alignment: AlignmentDirectional.bottomEnd,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          DateFormat('hh:mm a').format(widget.task.time),
                          style: TextStyle(
                            color: widget.task.done
                                ? colorScheme.onSecondary
                                : Colors.grey,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          DateFormat.yMMMEd().format(widget.task.date),
                          style: TextStyle(
                            color: widget.task.done
                                ? colorScheme.onSecondary
                                : Colors.grey,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
