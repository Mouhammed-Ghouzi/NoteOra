import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../home_screen/model/note_utils.dart';


class DateNoNotesState extends StatelessWidget {
  const DateNoNotesState({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = NoteTheme.isDark(context);

    return Container(
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/animations/green_duck.json',
            height: 140,
            repeat: true,
          ),
          const SizedBox(height: 12),
          Text(
            'No notes for this day',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}