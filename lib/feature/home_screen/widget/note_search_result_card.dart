import 'package:flutter/material.dart';
import '../model/note_utils.dart';

class NoteSearchResultCard extends StatelessWidget {
  const NoteSearchResultCard({
    super.key,
    required this.note,
    required this.onTap,
  });

  final Map<String, dynamic> note;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              NoteUtils.readTitle(note),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),

            // Content preview
            Text(
              NoteUtils.readContent(note),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF555555),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),

            // Date
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 14, color: Color(0xFF7A7A7A)),
                const SizedBox(width: 6),
                Text(
                  NoteUtils.formatDate(NoteUtils.readDate(note)),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7A7A7A),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}