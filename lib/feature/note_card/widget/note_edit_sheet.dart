import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../home_screen/model/note_utils.dart';
import 'note_color_picker.dart';


class NoteFormSheet extends StatefulWidget {
  const NoteFormSheet({
    super.key,
    required this.box,
    this.note,
    this.noteKey,
    this.defaultDate,
  });

  final Box box;
  final Map<String, dynamic>? note;
  final dynamic noteKey;
  final DateTime? defaultDate;

  bool get isEditing => noteKey != null;

  @override
  State<NoteFormSheet> createState() => _NoteFormSheetState();
}

class _NoteFormSheetState extends State<NoteFormSheet> {
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  late int _selectedColor;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.note?['title']?.toString() ?? '',
    );
    _contentController = TextEditingController(
      text: widget.note?['content']?.toString() ?? '',
    );
    _selectedColor =
        (widget.note?['color'] as int?) ?? NoteUtils.cardColors.first.value;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    if (title.isEmpty || content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill title and content')),
      );
      return;
    }

    final data = {
      'title': title,
      'content': content,
      'color': _selectedColor,
      'date': widget.note?['date'] ??
          NoteUtils.normalizeDate(
            widget.defaultDate ?? DateTime.now(),
          ).toIso8601String(),
    };

    if (widget.isEditing) {
      await widget.box.put(widget.noteKey, data);
    } else {
      await widget.box.add(data);
    }

    if (mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.isEditing ? 'Note updated' : 'Note added'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          MediaQuery.of(context).viewInsets.bottom +
              MediaQuery.of(context).padding.bottom +
              40,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Sheet title
              Text(
                widget.isEditing ? 'Edit note' : 'Add note',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: NoteTheme.primaryText(context),
                ),
              ),
              const SizedBox(height: 18),

              // Title field
              TextField(
                controller: _titleController,
                style: TextStyle(color: NoteTheme.primaryText(context)),
                cursorColor: NoteTheme.primaryText(context),
                decoration: InputDecoration(
                  hintText: 'Title',
                  hintStyle: TextStyle(color: NoteTheme.secondaryText(context)),
                  filled: true,
                  fillColor: NoteTheme.fieldColor(context),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Content field
              TextField(
                controller: _contentController,
                maxLines: 6,
                style: TextStyle(color: NoteTheme.primaryText(context)),
                cursorColor: NoteTheme.primaryText(context),
                decoration: InputDecoration(
                  hintText: 'Content',
                  hintStyle: TextStyle(color: NoteTheme.secondaryText(context)),
                  filled: true,
                  fillColor: NoteTheme.fieldColor(context),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Color picker label
              Text(
                'Choose color',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: NoteTheme.primaryText(context),
                ),
              ),
              const SizedBox(height: 10),

              // Color picker
              NoteColorPicker(
                selectedColor: _selectedColor,
                borderColor: NoteTheme.primaryText(context),
                onColorSelected: (color) =>
                    setState(() => _selectedColor = color),
              ),
              const SizedBox(height: 24),

              // Save / Update button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _save,
                  child: Text(widget.isEditing ? 'Update' : 'Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}