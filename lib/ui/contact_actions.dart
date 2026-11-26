import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openDoctorWhatsApp(BuildContext context) async {
  final opened = await launchUrl(
    Uri.parse('https://wa.me/923345024820'),
    mode: LaunchMode.externalApplication,
  );
  if (!opened && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Could not open WhatsApp.')),
    );
  }
}
