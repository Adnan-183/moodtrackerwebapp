import 'package:flutter/material.dart';
import 'enums.dart';

Color moodColor(MoodType mood) {
  switch (mood) {
    case MoodType.happy:
      return Colors.green;

    case MoodType.neutral:
      return Colors.orange;

    case MoodType.sad:
      return Colors.grey;
  }
}

String moodText(MoodType mood) {
  switch (mood) {
    case MoodType.happy:
      return "Happy";

    case MoodType.neutral:
      return "Neutral";

    case MoodType.sad:
      return "Sad";
  }
}

String dateText(DateTime d) {
  return "${d.day}/${d.month}";
}