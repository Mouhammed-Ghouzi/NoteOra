import 'package:flutter/material.dart';

class NoteUtils {
  NoteUtils._();

  static const List<Color> cardColors = [
    Color(0xFFD8E3F4),
    Color(0xFFF3D4E8),
    Color(0xFFF0DE99),
    Color(0xFFBFE3C8),
    Color(0xFFF1DDD3),
    Color(0xFFE7E0C4),
  ];

  static DateTime normalizeDate(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static bool isToday(DateTime date) =>
      isSameDay(date, normalizeDate(DateTime.now()));

  static DateTime? readDate(dynamic item) {
    if (item is Map) {
      final rawDate = item['date'];
      if (rawDate is DateTime) return normalizeDate(rawDate);
      if (rawDate is String) {
        final parsed = DateTime.tryParse(rawDate);
        if (parsed != null) return normalizeDate(parsed);
      }
    }
    return null;
  }

  static String readTitle(dynamic item) {
    if (item is Map) return (item['title'] ?? 'Untitled note').toString();
    return 'Untitled note';
  }

  static String readContent(dynamic item) {
    if (item is Map) return (item['content'] ?? '').toString();
    return '';
  }

  static int readColor(dynamic item, int index) {
    if (item is Map && item['color'] is int) return item['color'] as int;
    return cardColors[index % cardColors.length].value;
  }

  static String formatDate(DateTime? date) {
    if (date == null) return 'No date';
    return '${date.day} ${monthLabel(date)} ${date.year}';
  }

  static String weekdayLabel(DateTime date) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[date.weekday - 1];
  }

  static String monthLabel(DateTime date) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[date.month - 1];
  }
}

class NoteTheme {
  NoteTheme._();

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color primaryText(BuildContext context) =>
      isDark(context) ? Colors.white : Colors.black;

  static Color secondaryText(BuildContext context) =>
      isDark(context) ? Colors.white70 : const Color(0xFF555555);

  static Color sheetColor(BuildContext context) =>
      isDark(context) ? const Color(0xFF1E1E1E) : Colors.white;

  static Color fieldColor(BuildContext context) =>
      isDark(context) ? const Color(0xFF2A2A2A) : const Color(0xFFF3F3F3);
}