import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/mood_items.dart';
import '../utils/enums.dart';
import '../widgets/mood_button.dart';
import '../widgets/timeline_card.dart';

class MoodScreen extends StatefulWidget {
  const MoodScreen({super.key});

  @override
  State<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends State<MoodScreen> {
  final List<MoodItem> moods = [];

  int? activeIndex;

  void addMood(MoodType mood) {
    setState(() {
      moods.insert(
        0,
        MoodItem(
          mood: mood,
          date: DateTime.now(),
        ),
      );

      if (moods.length > 7) {
        moods.removeLast();
      }
    });
  }

  void animateMood(int index) {
    setState(() {
      activeIndex = index;
    });

    Future.delayed(const Duration(milliseconds: 450), () {
      if (mounted) {
        setState(() {
          activeIndex = null;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24.w),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 1000,
              ),
              child: Column(
                children: [
                  Text(
                    "Mood Tracker",
                    style: TextStyle(
                      fontSize: 34.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  Text(
                    "How are you feeling today?",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.black54,
                    ),
                  ),

                  SizedBox(height: 40.h),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        MoodButton(
                          mood: MoodType.happy,
                          onTap: () {
                            addMood(MoodType.happy);
                          },
                        ),

                        SizedBox(width: 18.w),

                        MoodButton(
                          mood: MoodType.neutral,
                          onTap: () {
                            addMood(MoodType.neutral);
                          },
                        ),

                        SizedBox(width: 18.w),

                        MoodButton(
                          mood: MoodType.sad,
                          onTap: () {
                            addMood(MoodType.sad);
                          },
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 50.h),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Past 7 Entries",
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 18.h),

                  SizedBox(
                    height: 190,
                    child: moods.isEmpty
                        ? Center(
                      child: Text(
                        "No mood entries yet",
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: Colors.black45,
                        ),
                      ),
                    )
                        : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: moods.length,
                      itemBuilder: (context, index) {
                        return TimelineCard(
                          item: moods[index],
                          active: activeIndex == index,
                          onTap: () {
                            animateMood(index);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}