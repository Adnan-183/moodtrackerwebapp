import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../models/mood_items.dart';
import '../painters/mood_painter.dart';
import '../utils/mood_utils.dart';

class TimelineCard extends StatelessWidget {
  final MoodItem item;
  final bool active;
  final VoidCallback onTap;

  const TimelineCard({
    super.key,
    required this.item,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130,
        margin: const EdgeInsets.only(right: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: moodColor(item.mood).withOpacity(0.12),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: moodColor(item.mood),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              dateText(item.date),
            ),
            const Gap( 12),
            AnimatedScale(
              scale: active ? 1.3 : 1,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutBack,
              child: CustomPaint(
                size: const Size(60, 60),
                painter: MoodPainter(
                  mood: item.mood,
                  color: moodColor(item.mood),
                ),
              ),
            ),
            const Gap( 10),
            Text(
              moodText(item.mood),
              style: TextStyle(
                color: moodColor(item.mood),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}