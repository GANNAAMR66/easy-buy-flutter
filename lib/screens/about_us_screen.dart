import 'package:flutter/material.dart';
import '../theme/kova_colors.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Us')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: KovaColors.primary,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: const Text('K', style: TextStyle(color: Colors.white, fontSize: 40, fontFamily: 'serif')),
            ),
            const SizedBox(height: 16),
            const Text('KOVA', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'serif')),
            const Text('Your Daily Essentials', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            const Text(
              'KOVA is a modern, tactile e-commerce destination for curated accessories, jewelry, hairpieces, bags, and beauty essentials. Designed with warm minimalism to elevate your everyday style.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}
