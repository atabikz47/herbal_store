/// Supabase connection settings.
///
/// 1. Open your Supabase project → Project Settings → API.
/// 2. Paste the "Project URL" and the "anon public" key below
///    (or pass them at build time with --dart-define, see README).
///
/// The anon key is designed to be shipped inside apps — your data is
/// protected by the Row Level Security rules in supabase/01_schema.sql.
/// NEVER put the service_role key in this app.
class AppConfig {
  const AppConfig._();

  static const supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://lwpgbezayqujjdprppii.supabase.co',
  );

  static const supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imx3cGdiZXpheXF1ampkcHJwcGlpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTA4NTkxOTEsImV4cCI6MjEwNjQzNTE5MX0.NG_qkeH6XhiUEdM9Bi-z_bhk68fugV64JjABTZJ8mP0',
  );

  static bool get isConfigured =>
      (supabaseUrl.startsWith('https://') ||
          supabaseUrl.startsWith('http://')) &&
      !supabaseAnonKey.startsWith('PASTE_') &&
      supabaseAnonKey.isNotEmpty;
}
