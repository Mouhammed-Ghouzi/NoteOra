import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../home_screen/model/note_utils.dart';
import '../widget/note_card.dart';
import '../widget/note_edit_sheet.dart';
import '../widget/note_empty_state.dart';

import '../widget/note_details_dialog.dart';


class NoteCardBoard extends StatefulWidget {
  const NoteCardBoard({
    super.key,
    this.boxName = 'notesBox',
  });

  final String boxName;

  @override
  State<NoteCardBoard> createState() => _NoteCardBoardState();
}

class _NoteCardBoardState extends State<NoteCardBoard> {
  Box<dynamic> get box => Hive.box<dynamic>(widget.boxName);

  void _openForm({Map<String, dynamic>? note, dynamic noteKey}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: NoteTheme.sheetColor(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => NoteFormSheet(
        box: box,
        note: note,
        noteKey: noteKey,
      ),
    );
  }

  void _openDetails({required Map<String, dynamic> note, required dynamic noteKey}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => NoteDetailsDialog(
        box: box,
        note: note,
        noteKey: noteKey,
        onEdit: () => _openForm(note: note, noteKey: noteKey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box<dynamic>>(
      valueListenable: box.listenable(),
      builder: (context, hiveBox, _) {
        final entries = hiveBox.toMap().entries.map((e) {
          return MapEntry(e.key, Map<String, dynamic>.from(e.value as Map));
        }).toList();

        final bottomInset = MediaQuery.of(context).padding.bottom;

        return Stack(
          children: [
            if (entries.isEmpty)
              const NoteEmptyState()
            else
              NoteGrid(
                entries: entries,
                onTap: _openDetails,
              ),
            Positioned(
              right: 8,
              bottom: bottomInset + 28,
              child: FloatingActionButton(
                backgroundColor: Colors.black,
                onPressed: _openForm,
                child: const Icon(Icons.add, color: Colors.white, size: 34),
              ),
            ),
          ],
        );
      },
    );
  }
}