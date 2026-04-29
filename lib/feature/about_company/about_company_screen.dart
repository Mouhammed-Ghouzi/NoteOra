import 'package:flutter/material.dart';

class AboutCompanyScreen extends StatelessWidget {
  const AboutCompanyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryTextColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About Company'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    Text(
                      'Our Company',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: primaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'BitOra is a software development services company that helps clients build digital solutions and turn ideas into practical software products.',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: primaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Mission',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: primaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Clean, maintainable code delivered by senior developers with deep industry expertise.',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: primaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'What We Do',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: primaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'We transform complex challenges into intuitive, user-friendly digital products.',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: primaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Contact',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: primaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Email: bitora.office@gmail.com\nWebsite: https://bitora-team.vercel.app/',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: primaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Center(
                      child: Image.asset(
                        'assets/images/bitoralogo.png',
                        height: 180,
                        width: 180,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '© 2026 BitOra. All rights reserved.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: secondaryTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}