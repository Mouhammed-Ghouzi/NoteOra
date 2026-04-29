import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../home_screen/model/note_utils.dart';
import '../../note_card/widget/note_edit_sheet.dart';
import '../widget/date_day_strip.dart';
import '../widget/date_no_notes_state.dart';
import '../widget/date_note_details_sheet.dart';
import '../widget/date_notes_grid.dart';
import '../widget/date_previous_days_sheet.dart';


class DateNotesPicker extends StatefulWidget {
  const DateNotesPicker({
    super.key,
    this.boxName = 'notesBox',
    this.daysToShow = 7,
  });

  final String boxName;
  final int daysToShow;

  @override
  State<DateNotesPicker> createState() => _DateNotesPickerState();
}

class _DateNotesPickerState extends State<DateNotesPicker> {
  late DateTime selectedDate;
  late int _visibleDaysCount;

  Box get box => Hive.box(widget.boxName);

  @override
  void initState() {
    super.initState();
    selectedDate = NoteUtils.normalizeDate(DateTime.now());
    _visibleDaysCount = widget.daysToShow;
  }

  List<DateTime> get _visibleDays {
    final today = NoteUtils.normalizeDate(DateTime.now());
    return List.generate(
      _visibleDaysCount,
          (i) => today.subtract(Duration(days: i)),
    );
  }

  List<DateTime> _allNoteDays(Box box) {
    final today = NoteUtils.normalizeDate(DateTime.now());
    final uniqueDays = <DateTime>{};
    for (final item in box.values) {
      final noteDate = NoteUtils.readDate(item);
      if (noteDate != null && !noteDate.isAfter(today)) {
        uniqueDays.add(noteDate);
      }
    }
    return uniqueDays.toList()..sort((a, b) => b.compareTo(a));
  }

  List<DateTime> _olderDays(Box box) {
    final today = NoteUtils.normalizeDate(DateTime.now());
    final lastVisible = today.subtract(Duration(days: _visibleDaysCount - 1));
    return _allNoteDays(box).where((d) => d.isBefore(lastVisible)).toList();
  }

  bool _hasMorePreviousDays(Box box) => _olderDays(box).isNotEmpty;

  void _selectOlderDay(DateTime day) {
    final today = NoteUtils.normalizeDate(DateTime.now());
    final normalized = NoteUtils.normalizeDate(day);
    final diff = today.difference(normalized).inDays + 1;
    setState(() {
      selectedDate = normalized;
      if (diff > _visibleDaysCount) _visibleDaysCount = diff;
    });
  }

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
        defaultDate: selectedDate,
      ),
    );
  }

  void _openDetails({
    required Map<String, dynamic> note,
    required dynamic boxKey,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: NoteTheme.sheetColor(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => DateNoteDetailsSheet(
        note: note,
        boxKey: boxKey,
        box: box,
        onEdit: () => _openForm(note: note, noteKey: boxKey),
      ),
    );
  }

  void _openPreviousDays(Box box) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: NoteTheme.sheetColor(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => DatePreviousDaysSheet(
        days: _olderDays(box),
        selectedDate: selectedDate,
        onDaySelected: (day) {
          Navigator.pop(context);
          _selectOlderDay(day);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryText = NoteTheme.primaryText(context);

    return ValueListenableBuilder<Box>(
      valueListenable: box.listenable(),
      builder: (context, box, _) {
        final filteredEntries = box.toMap().entries.where((entry) {
          final noteDate = NoteUtils.readDate(entry.value);
          return noteDate != null && NoteUtils.isSameDay(noteDate, selectedDate);
        }).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Day strip
            DateDayStrip(
              days: _visibleDays,
              selectedDate: selectedDate,
              onDaySelected: (day) => setState(() => selectedDate = day),
            ),
            const SizedBox(height: 12),

            // See all button
            if (_hasMorePreviousDays(box))
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => _openPreviousDays(box),
                  child: Text('See all', style: TextStyle(color: primaryText)),
                ),
              ),
            const SizedBox(height: 8),

            // Section title + add button
            Row(
              children: [
                Expanded(
                  child: Text(
                    NoteUtils.isToday(selectedDate)
                        ? "Today's Notes"
                        : 'Notes for ${selectedDate.day} ${NoteUtils.monthLabel(selectedDate)}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: primaryText,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _openForm,
                  icon: Icon(Icons.add_circle, size: 30, color: primaryText),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Notes grid or empty state
            Expanded(
              child: filteredEntries.isEmpty
                  ? const DateNoNotesState()
                  : DateNotesGrid(
                entries: filteredEntries,
                onTap: _openDetails,
              ),
            ),
          ],
        );
      },
    );
  }
}