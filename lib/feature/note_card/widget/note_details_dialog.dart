import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../home_screen/model/note_utils.dart';


class NoteDetailsDialog extends StatelessWidget {
  const NoteDetailsDialog({
    super.key,
    required this.box,
    required this.note,
    required this.noteKey,
    required this.onEdit,
  });

  final Box box;
  final Map<String, dynamic> note;
  final dynamic noteKey;
  final VoidCallback onEdit;

  Future<void> _confirmDelete(BuildContext context) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (confirmCtx) => AlertDialog(
        backgroundColor: NoteTheme.sheetColor(context),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Delete note?',
          style: TextStyle(color: NoteTheme.primaryText(context)),
        ),
        content: Text(
          'This action cannot be undone.',
          style: TextStyle(color: NoteTheme.secondaryText(context)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(confirmCtx).pop(false),
            child: Text(
              'Cancel',
              style: TextStyle(color: NoteTheme.primaryText(context)),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(confirmCtx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete == true) {
      await box.delete(noteKey);
      if (context.mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Note deleted')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: NoteTheme.sheetColor(context),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.75,
          minWidth: double.maxFinite,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                children: [
                  Expanded(
                    child: Text(
                      (note['title'] ?? '').toString(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: NoteTheme.primaryText(context),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit',
                    onPressed: () {
                      Navigator.of(context).pop();
                      onEdit();
                    },
                    icon: Icon(
                      Icons.edit_outlined,
                      color: NoteTheme.primaryText(context),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Delete',
                    onPressed: () => _confirmDelete(context),
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 16),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    (note['content'] ?? '').toString(),
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: NoteTheme.primaryText(context),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}