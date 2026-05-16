import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../painters/mood_painter.dart';
import '../utils/enums.dart';
import '../utils/mood_utils.dart';

class MoodButton extends StatelessWidget {
  final MoodType mood;
  final VoidCallback onTap;

  const MoodButton({
    super.key,
    required this.mood,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: moodColor(mood).withOpacity(0.12),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: moodColor(mood),
            width: 2,
          ),
        ),
        child: Column(
          children: [
            CustomPaint(
              size: const Size(70, 70),
              painter: MoodPainter(
                mood: mood,
                color: moodColor(mood),
              ),
            ),
            const Gap( 12),
            Text(
              moodText(mood),
              style: TextStyle(
                color: moodColor(mood),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}