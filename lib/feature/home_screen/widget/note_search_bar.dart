import 'package:flutter/material.dart';
import 'notes_search_sheet.dart';

class NotesSearchBar extends StatelessWidget {
  const NotesSearchBar({
    super.key,
    this.boxName = 'notesBox',
  });

  final String boxName;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          builder: (context) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: NotesSearchSheet(boxName: boxName),
            );
          },
        );
      },
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFFEAEAEA),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: const Row(
          children: [
            Icon(Icons.search, size: 24, color: Color(0xFF7A7A7A)),
            SizedBox(width: 10),
            Text(
              'Search for notes',
              style: TextStyle(
                color: Color(0xFF7A7A7A),
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}