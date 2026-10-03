import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';

/// Shown instead of crashing when the Supabase URL/key are not set yet.
class SetupRequiredApp extends StatelessWidget {
  const SetupRequiredApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  BrandMark(),
                  SizedBox(height: 32),
                  EmptyState(
                    icon: Icons.settings_suggest_rounded,
                    title: 'Connect your Supabase project',
                    message:
                        'Open lib/config.dart and paste your Supabase Project '
                        'URL and anon public key (Supabase → Project Settings '
                        '→ API), then restart the app.',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
