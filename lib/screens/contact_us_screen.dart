import 'package:flutter/material.dart';
import '../theme/kova_colors.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final msgCtrl = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Contact Us')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const ListTile(leading: Icon(Icons.email_outlined), title: Text('support@kova.studio')),
            const ListTile(leading: Icon(Icons.phone_outlined), title: Text('+20 100 000 0000')),
            const ListTile(leading: Icon(Icons.location_on_outlined), title: Text('Tanta, Egypt')),
            const Divider(height: 32),
            const Text('Send us a message', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              controller: msgCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Write your message here...',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: KovaColors.primary, foregroundColor: Colors.white),
                onPressed: () {
                  msgCtrl.clear();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Message sent successfully!')),
                  );
                },
                child: const Text('Send Message'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
