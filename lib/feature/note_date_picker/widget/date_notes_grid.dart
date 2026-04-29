import 'package:flutter/material.dart';
import 'date_note_card.dart';

class DateNotesGrid extends StatelessWidget {
  const DateNotesGrid({
    super.key,
    required this.entries,
    required this.onTap,
  });

  final List<MapEntry<dynamic, dynamic>> entries;
  final void Function({
  required Map<String, dynamic> note,
  required dynamic boxKey,
  }) onTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.only(bottom: 12),
      itemCount: entries.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        mainAxisExtent: 180,
      ),
      itemBuilder: (context, index) {
        final entry = entries[index];
        final note = Map<String, dynamic>.from(entry.value as Map);
        return DateNoteCard(
          note: note,
          fallbackColorIndex: index,
          onTap: () => onTap(note: note, boxKey: entry.key),
        );
      },
    );
  }
}