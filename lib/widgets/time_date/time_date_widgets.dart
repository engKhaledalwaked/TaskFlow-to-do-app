import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeWidget extends StatelessWidget {
  const TimeWidget({super.key, required this.Timepicked, required this.time});

  final VoidCallback Timepicked;
  final DateTime time;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? Colors.grey[600]! : Colors.grey;
    final bgColor = isDark ? Colors.grey[800]! : Colors.grey.shade200;

    return GestureDetector(
      onTap: Timepicked,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Text(
                'Time',
                style: TextStyle(color: Colors.grey[400], fontSize: 18),
              ),
              const Spacer(),
              Container(
                height: 35,
                width: 75,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    DateFormat('hh:mm a').format(time),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DateWidget extends StatelessWidget {
  const DateWidget({super.key, required this.Datepicked, required this.date});
  final VoidCallback Datepicked;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? Colors.grey[600]! : Colors.grey;
    final bgColor = isDark ? Colors.grey[800]! : Colors.grey.shade200;

    return GestureDetector(
      onTap: Datepicked,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Text(
                'Date',
                style: TextStyle(color: Colors.grey[400], fontSize: 18),
              ),
              const Spacer(),
              Container(
                height: 35,
                width: 135,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    DateFormat.yMMMEd().format(date),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
