import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double progress = 0;

  @override
  void initState() {
    super.initState();
    startLoading();
  }

  Future<void> startLoading() async {
    for (int i = 1; i <= 50; i++) {
      await Future.delayed(const Duration(milliseconds: 50));
      if (!mounted) return;
      setState(() => progress = i / 50);
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFD95D39);

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(gradient: appGradient(context)),
        child: Column(
          children: [
            const Spacer(),
            Container(
              width: 108,
              height: 108,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: orange,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'K',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 36,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'KOVA',
              style: TextStyle(fontFamily: 'serif', fontSize: 28),
            ),
            const Text('Your Daily Essentials'),
            const Spacer(),
            SizedBox(
              width: 150,
              child: LinearProgressIndicator(value: progress, color: orange),
            ),
            const SizedBox(height: 14),
            const Text('Curated Accessories & Beauty'),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}