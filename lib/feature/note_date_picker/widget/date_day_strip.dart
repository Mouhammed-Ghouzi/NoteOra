import 'package:flutter/material.dart';
import '../../home_screen/model/note_utils.dart';
import 'date_day_card.dart';


class DateDayStrip extends StatelessWidget {
  const DateDayStrip({
    super.key,
    required this.days,
    required this.selectedDate,
    required this.onDaySelected,
  });

  final List<DateTime> days;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDaySelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final day = days[index];
          return DateDayCard(
            day: day,
            isSelected: NoteUtils.isSameDay(day, selectedDate),
            onTap: () => onDaySelected(day),
          );
        },
      ),
    );
  }
}