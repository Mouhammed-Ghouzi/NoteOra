import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../home_screen/model/note_utils.dart';


class DateNoteDetailsSheet extends StatelessWidget {
  const DateNoteDetailsSheet({
    super.key,
    required this.note,
    required this.boxKey,
    required this.box,
    required this.onEdit,
  });

  final Map<String, dynamic> note;
  final dynamic boxKey;
  final Box box;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final primaryText = NoteTheme.primaryText(context);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          20 + MediaQuery.of(context).padding.bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                NoteUtils.readTitle(note),
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: primaryText,
                ),
              ),
              const SizedBox(height: 14),

              // Content
              Text(
                NoteUtils.readContent(note),
                style: TextStyle(fontSize: 16, height: 1.5, color: primaryText),
              ),
              const SizedBox(height: 24),

              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primaryText,
                        side: BorderSide(color: primaryText),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        onEdit();
                      },
                      child: const Text('Edit'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {
                        await box.delete(boxKey);
                        if (context.mounted) Navigator.pop(context);
                      },
                      child: const Text('Delete'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}