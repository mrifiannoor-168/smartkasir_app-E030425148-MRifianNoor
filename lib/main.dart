// Mengimpor pustaka antarmuka Material Design utama dari framework Flutter
import 'package:material_ui/material_ui.dart';

// Tahap 7.5: Impor halaman Splash Screen sebagai titik awal aplikasi
import 'pages/splash_screen_page.dart';

// Fungsi utama (entry point) aplikasi SmartKasir
void main() {
  runApp(const SmartKasirApp());
}

// Deklarasi kelas root aplikasi turunan StatelessWidget
class SmartKasirApp extends StatelessWidget {
  const SmartKasirApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Live Tweak 1: Ubah seedColor tema Material 3 dari biru navy ke Colors.teal
    final colorScheme = ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'SmartKasir',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        appBarTheme: AppBarTheme(
          centerTitle: true,
          elevation: 2,
          backgroundColor: colorScheme.primary,
          foregroundColor: Colors.white,
        ),
      ),
      // Titik awal aplikasi dibuka pertama kali melalui SplashScreenPage (timer 10 detik)
      home: const SplashScreenPage(),
    );
  }
}
