import 'package:flutter/material.dart';
import '../../home_screen/model/note_utils.dart';


class DateDayCard extends StatelessWidget {
  const DateDayCard({
    super.key,
    required this.day,
    required this.isSelected,
    required this.onTap,
  });

  final DateTime day;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = NoteTheme.isDark(context);
    final primaryText = NoteTheme.primaryText(context);

    final unselectedBg =
    isDark ? const Color(0xFF2A2A2A) : Colors.white;
    final unselectedBorder =
    isDark ? const Color(0xFF3A3A3A) : const Color(0xFFD8D8D8);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 94,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF111216) : unselectedBg,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? const Color(0xFF111216) : unselectedBorder,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              NoteUtils.weekdayLabel(day),
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : primaryText,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${day.day}',
              style: TextStyle(
                fontSize: 46,
                height: 0.95,
                fontWeight: FontWeight.w800,
                color: isSelected ? Colors.white : primaryText,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              NoteUtils.monthLabel(day),
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : primaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}