import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:note_app/core/local_storage.dart';
import 'package:note_app/feature/home_screen/screen/home_screen.dart';
import 'screen1.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkIfSeen();
  }

  Future<void> _checkIfSeen() async {
    final seen = await LocalStorage.getAppData('seen') ?? false;

    if (!mounted) return;

    if (seen == true) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _onIntroEnd() async {
    await LocalStorage.saveAppData('seen', true);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const HomeScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;

    if (_isLoading) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            color: primaryTextColor,
          ),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: IntroductionScreen(
          globalBackgroundColor: Theme.of(context).scaffoldBackgroundColor,
          rawPages: [
            Screen1(
              imagePath: 'assets/images/image1-removebg.png',
              title: 'Welcome to NoteOra',
              subtitle:
              'Write your ideas quickly and keep everything in one place.',
              titleColor: primaryTextColor,
              subtitleColor: secondaryTextColor,
            ),
            Screen1(
              imagePath: 'assets/images/image2-removebg.png',
              title: 'Organize your notes easily',
              subtitle:
              'Group your thoughts, plans, and daily tasks with ease.',
              titleColor: primaryTextColor,
              subtitleColor: secondaryTextColor,
            ),
            Screen1(
              imagePath: 'assets/images/image3-removebg.png',
              title: 'Stay productive every day',
              subtitle:
              'Review your notes anytime and stay focused on what matters.',
              titleColor: primaryTextColor,
              subtitleColor: secondaryTextColor,
            ),
          ],
          showSkipButton: true,
          showNextButton: true,
          skip: Text(
            'Skip',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: secondaryTextColor,
            ),
          ),
          next: Icon(
            Icons.arrow_forward,
            color: primaryTextColor,
          ),
          done: Text(
            'Done',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: primaryTextColor,
            ),
          ),
          onDone: _onIntroEnd,
          onSkip: _onIntroEnd,
          dotsDecorator: DotsDecorator(
            size: const Size(10, 10),
            activeSize: const Size(24, 10),
            activeColor: primaryTextColor,
            color: isDark ? Colors.white24 : Colors.black26,
            spacing: const EdgeInsets.symmetric(horizontal: 4),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          controlsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
        ),
      ),
    );
  }
}