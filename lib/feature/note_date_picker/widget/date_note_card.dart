import 'package:flutter/material.dart';
import '../../home_screen/model/note_utils.dart';


class DateNoteCard extends StatelessWidget {
  const DateNoteCard({
    super.key,
    required this.note,
    required this.fallbackColorIndex,
    required this.onTap,
  });

  final Map<String, dynamic> note;
  final int fallbackColorIndex;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = NoteTheme.isDark(context);
    final color = Color(NoteUtils.readColor(note, fallbackColorIndex));

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              NoteUtils.readTitle(note),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                height: 1.05,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Text(
                NoteUtils.readContent(note),
                maxLines: 7,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.35,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}