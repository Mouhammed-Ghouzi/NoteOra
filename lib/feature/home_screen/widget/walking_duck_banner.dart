import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class WalkingDuckBanner extends StatefulWidget {
  const WalkingDuckBanner({super.key});

  @override
  State<WalkingDuckBanner> createState() => _WalkingDuckBannerState();
}

class _WalkingDuckBannerState extends State<WalkingDuckBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _walkController;
  late final Animation<double> _walkAnimation;

  @override
  void initState() {
    super.initState();

    _walkController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _walkAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _walkController,
        curve: Curves.linear,
      ),
    );

    _walkController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _walkController.reset();
        _walkController.forward();
      }
    });

    _walkController.forward();
  }

  @override
  void dispose() {
    _walkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox(
        height: 120,
        width: double.infinity,
        child: LayoutBuilder(
          builder: (context, constraints) {
            const duckWidth = 150.0;
            final startLeft = -duckWidth;
            final endLeft = constraints.maxWidth;

            return Stack(
              children: [
                AnimatedBuilder(
                  animation: _walkAnimation,
                  builder: (context, child) {
                    final left =
                        startLeft + ((endLeft - startLeft) * _walkAnimation.value);

                    return Positioned(
                      left: left,
                      top: 8,
                      child: child!,
                    );
                  },
                  child: SizedBox(
                    width: duckWidth,
                    height: duckWidth,
                    child: Lottie.asset(
                      'assets/animations/walking_duck.json',
                      fit: BoxFit.contain,
                      repeat: true,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}