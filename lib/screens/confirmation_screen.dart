import 'package:flutter/material.dart';

import '../models/registration_args.dart';

/// Screen 2 (route "/confirmation"): shows the data passed as route arguments.
class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  static const Color brandRed = Color(0xFFB83A2A);

  @override
  Widget build(BuildContext context) {
    // Read the arguments sent by Navigator.pushNamed().
    final args = ModalRoute.of(context)!.settings.arguments as RegistrationArgs;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: brandRed,
        foregroundColor: Colors.white,
        title: const Text('Confirmation'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Icon(Icons.check_circle, size: 72, color: brandRed),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'Registration Successful',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 24),
              _InfoRow(label: 'Full Name', value: args.fullName),
              const SizedBox(height: 12),
              _InfoRow(label: 'Email Address', value: args.email),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandRed,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Back',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One labeled line, such as "Full Name: Juan Dela Cruz".
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFBEDEA),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B6B6B)),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
