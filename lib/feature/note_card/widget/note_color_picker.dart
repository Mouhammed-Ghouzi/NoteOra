import 'package:flutter/material.dart';
import '../../home_screen/model/note_utils.dart';

class NoteColorPicker extends StatelessWidget {
  const NoteColorPicker({
    super.key,
    required this.selectedColor,
    required this.onColorSelected,
    this.borderColor = Colors.black,
  });

  final int selectedColor;
  final ValueChanged<int> onColorSelected;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: NoteUtils.cardColors.map((color) {
        final isSelected = selectedColor == color.value;
        return GestureDetector(
          onTap: () => onColorSelected(color.value),
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? borderColor : Colors.transparent,
                width: 2,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}