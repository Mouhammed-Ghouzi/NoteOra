import 'package:flutter/material.dart';
import '../../home_screen/model/note_utils.dart';


class NoteGrid extends StatelessWidget {
  const NoteGrid({
    super.key,
    required this.entries,
    required this.onTap,
  });

  final List<MapEntry<dynamic, Map<String, dynamic>>> entries;
  final void Function({
  required Map<String, dynamic> note,
  required dynamic noteKey,
  }) onTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.only(bottom: 150),
      itemCount: entries.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        mainAxisExtent: 170,
      ),
      itemBuilder: (context, index) {
        final entry = entries[index];
        return NoteCard(
          noteKey: entry.key,
          note: entry.value,
          fallbackColorIndex: index,
          onTap: onTap,
        );
      },
    );
  }
}

class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.noteKey,
    required this.note,
    required this.fallbackColorIndex,
    required this.onTap,
  });

  final dynamic noteKey;
  final Map<String, dynamic> note;
  final int fallbackColorIndex;
  final void Function({
  required Map<String, dynamic> note,
  required dynamic noteKey,
  }) onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = NoteTheme.isDark(context);

    final colorValue = note['color'] as int?;
    final cardColor = colorValue != null
        ? Color(colorValue)
        : NoteUtils.cardColors[fallbackColorIndex % NoteUtils.cardColors.length];

    return GestureDetector(
      onTap: () => onTap(note: note, noteKey: noteKey),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              (note['title'] ?? '').toString(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700,
                height: 1.05,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Text(
                (note['content'] ?? '').toString(),
                maxLines: 6,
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