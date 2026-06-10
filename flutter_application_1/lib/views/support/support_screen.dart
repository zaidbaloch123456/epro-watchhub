import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CUSTOMER SUPPORT')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'How can we help you?',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _buildSupportOption(Icons.chat_bubble_outline, 'Live Chat', 'Average wait time: 2 mins'),
            _buildSupportOption(Icons.email_outlined, 'Email Support', 'Response within 24 hours'),
            _buildSupportOption(Icons.phone_outlined, 'Phone Support', '+1 (800) WATCH-HUB'),
            
            const SizedBox(height: 40),
            const Text(
              'Frequently Asked Questions',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildFAQ('Are these watches authentic?', 'Yes, all watches on WatchHub are 100% authentic and come with original box and papers.'),
            _buildFAQ('What is your return policy?', 'We offer a 30-day no-questions-asked return policy for all unworn timepieces.'),
            _buildFAQ('How long does shipping take?', 'Express shipping takes 3-5 business days globally.'),
            _buildFAQ('Do you provide international warranty?', 'Yes, all our luxury watches come with a 2-year international manufacturer warranty.'),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportOption(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppConstants.charcoalGray,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppConstants.primaryGold, size: 28),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 13)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white24),
        ],
      ),
    );
  }

  Widget _buildFAQ(String question, String answer) {
    return ExpansionTile(
      title: Text(question, style: const TextStyle(fontWeight: FontWeight.w500, color: AppConstants.secondarySilver)),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(answer, style: const TextStyle(color: Colors.white70, height: 1.5)),
        ),
      ],
    );
  }
}
