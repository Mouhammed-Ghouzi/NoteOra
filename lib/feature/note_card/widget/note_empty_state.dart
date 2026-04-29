import 'package:flutter/material.dart';
import '../../home_screen/model/note_utils.dart';


class NoteEmptyState extends StatelessWidget {
  const NoteEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'No notes yet',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: NoteTheme.primaryText(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap + to create your first note',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: NoteTheme.secondaryText(context),
            ),
          ),
        ],
      ),
    );
  }
}