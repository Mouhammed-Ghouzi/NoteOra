import 'package:flutter/material.dart';
import 'package:note_app/feature/home_screen/widget/note_search_bar.dart';
import '../../settings/settings_screen.dart';
import '../../note_date_picker/screen/date_note_picker.dart';
import '../widget/walking_duck_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        bottom: true,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            20 + MediaQuery.of(context).padding.bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SettingsScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAEAEA),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.settings_outlined,
                        size: 24,
                        color: Color(0xFF7A7A7A),
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  const Expanded(
                    child: NotesSearchBar(),
                  ),
                ],
              ),
              const WalkingDuckBanner(),
              const Expanded(
                child: DateNotesPicker(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}