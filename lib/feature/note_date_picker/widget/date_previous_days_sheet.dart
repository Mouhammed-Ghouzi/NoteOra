import 'package:flutter/material.dart';
import '../../home_screen/model/note_utils.dart';


class DatePreviousDaysSheet extends StatelessWidget {
  const DatePreviousDaysSheet({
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
    final isDark = NoteTheme.isDark(context);
    final primaryText = NoteTheme.primaryText(context);
    final secondaryText = NoteTheme.secondaryText(context);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          20 + MediaQuery.of(context).padding.bottom,
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.62,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Previous Days',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: primaryText,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tap a day to view its notes',
                style: TextStyle(fontSize: 14, color: secondaryText),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: GridView.builder(
                  itemCount: days.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 110,
                  ),
                  itemBuilder: (context, index) {
                    final day = days[index];
                    final isSelected = NoteUtils.isSameDay(day, selectedDate);

                    return InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => onDaySelected(day),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF111216)
                              : (isDark
                              ? const Color(0xFF2A2A2A)
                              : const Color(0xFFF4F4F4)),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF111216)
                                : (isDark
                                ? const Color(0xFF3A3A3A)
                                : const Color(0xFFD9D9D9)),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              NoteUtils.weekdayLabel(day),
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: isSelected ? Colors.white : primaryText,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${day.day}',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: isSelected ? Colors.white : primaryText,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              NoteUtils.monthLabel(day),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: isSelected ? Colors.white : primaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}