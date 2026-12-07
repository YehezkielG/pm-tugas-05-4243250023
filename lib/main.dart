import 'package:material_ui/material_ui.dart';

import 'screens/halaman_umkm.dart';

void main() {
  runApp(const AplikasiUmkm());
}

/// Widget akar aplikasi Kedai Rasa Medan.
/// Menggunakan StatefulWidget karena mengelola perubahan ThemeMode (terang/gelap).
class AplikasiUmkm extends StatefulWidget {
  const AplikasiUmkm({super.key});

  @override
  State<AplikasiUmkm> createState() => _AplikasiUmkmState();
}

class _AplikasiUmkmState extends State<AplikasiUmkm> {
  // Warna dasar (seed color) satu-satunya warna yang didefinisikan langsung.
  static const Color _seedColor = Color(0xFF1B5E20);

  ThemeMode _themeMode = ThemeMode.light;

  void _ubahTema(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kedai Rasa Medan',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
      ),
      home: HalamanUmkm(
        isDarkMode: _themeMode == ThemeMode.dark,
        onThemeChanged: _ubahTema,
      ),
    );
  }
}
