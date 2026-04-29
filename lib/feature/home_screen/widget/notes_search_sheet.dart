import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../model/note_utils.dart';
import '../../note_card/widget/note_edit_sheet.dart';
import 'note_search_result_card.dart';
import '../../note_card/widget/note_details_dialog.dart';


class NotesSearchSheet extends StatefulWidget {
  const NotesSearchSheet({super.key, required this.boxName});

  final String boxName;

  @override
  State<NotesSearchSheet> createState() => _NotesSearchSheetState();
}

class _NotesSearchSheetState extends State<NotesSearchSheet> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  String _query = '';

  Box get box => Hive.box(widget.boxName);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _searchResults(Box box) {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return [];

    final results = <Map<String, dynamic>>[];

    for (final entry in box.toMap().entries) {
      final value = entry.value;
      if (value is Map) {
        final title = NoteUtils.readTitle(value).toLowerCase();
        final content = NoteUtils.readContent(value).toLowerCase();
        if (title.contains(query) || content.contains(query)) {
          results.add({'key': entry.key, 'note': Map<String, dynamic>.from(value)});
        }
      }
    }

    results.sort((a, b) {
      final dateA = NoteUtils.readDate(a['note']);
      final dateB = NoteUtils.readDate(b['note']);
      if (dateA == null && dateB == null) return 0;
      if (dateA == null) return 1;
      if (dateB == null) return -1;
      return dateB.compareTo(dateA);
    });

    return results;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: box.listenable(),
      builder: (context, box, _) {
        final results = _searchResults(box);

        return SafeArea(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.80,
            child: Column(
              children: [
                // Drag handle
                Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD0D0D0),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 18),

                // Search field
                Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAEAEA),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TextField(
                    controller: _searchController,
                    focusNode: _focusNode,
                    onChanged: (value) => setState(() => _query = value),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                    decoration: InputDecoration(
                      hintText: 'Search for notes',
                      hintStyle: const TextStyle(
                        color: Color(0xFF7A7A7A),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      prefixIcon: const Icon(Icons.search, size: 22, color: Color(0xFF7A7A7A)),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.close, size: 20),
                      )
                          : IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_downward, size: 20),
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Results area
                Expanded(
                  child: _query.isEmpty
                      ? const Center(
                    child: Text(
                      'Type to search your notes',
                      style: TextStyle(fontSize: 15, color: Color(0xFF7A7A7A)),
                    ),
                  )
                      : results.isEmpty
                      ? const Center(
                    child: Text(
                      'No matching notes found',
                      style: TextStyle(fontSize: 15, color: Color(0xFF7A7A7A)),
                    ),
                  )
                      : ListView.separated(
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    itemCount: results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final noteKey = results[index]['key'];
                      final note = results[index]['note'] as Map<String, dynamic>;

                      NoteSearchResultCard(
                        note: note,
                        onTap: () => showDialog(
                          context: context,
                          builder: (_) => NoteDetailsDialog(
                            noteKey: noteKey,
                            note: note,
                            box: box,
                            onEdit: () => showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.white,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                              ),
                              builder: (_) => NoteFormSheet(
                                box: box,
                                note: note,
                                noteKey: noteKey,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}