import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/header_usaha.dart';
import '../widgets/kartu_kontak.dart';
import '../widgets/kartu_menu.dart';

/// Halaman utama UMKM kuliner Medan (Kedai Rasa Medan).
/// StatelessWidget karena tidak menyimpan state internal; seluruh data
/// tampilan bersifat tetap dan callback tema diterima dari parent.
class HalamanUmkm extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const HalamanUmkm({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  static final GlobalKey _menuSectionKey = GlobalKey();
  static const String _alamatUsaha = 'Jl. Dr. Mansyur No. 88, Medan Baru, Medan';
  static const String _teleponUsaha = '+62 813-7024-5023';

  void _tampilkanPesan(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(pesan),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Future<void> _salinAlamat(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: _alamatUsaha));
    if (!context.mounted) return;
    _tampilkanPesan(context, 'Alamat Kedai Rasa Medan disalin.');
  }

  void _menujuDaftarMenu() {
    final menuContext = _menuSectionKey.currentContext;
    if (menuContext != null) {
      Scrollable.ensureVisible(
        menuContext,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kedai Rasa Medan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: isDarkMode ? 'Ganti ke mode terang' : 'Ganti ke mode gelap',
            onPressed: () => onThemeChanged(!isDarkMode),
            icon: Icon(
              isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Bagian kepala: gambar, nama usaha, deskripsi singkat, dan tombol aksi.
          HeaderUsaha(
            nama: 'Kedai Rasa Medan',
            tagline: 'UMKM Kuliner Khas Medan',
            deskripsi:
                'Sajian kuliner autentik khas Medan dengan bumbu rempah pilihan, '
                'dimasak segar setiap hari untuk cita rasa rumahan.',
            imageUrl:
                'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200&q=85',
            onLihatMenu: _menujuDaftarMenu,
            onHubungi: () {
              _tampilkanPesan(
                context,
                'Hubungi Kedai Rasa Medan di $_teleponUsaha',
              );
            },
          ),

          const SizedBox(height: 24),

          // Bagian informasi kontak usaha.
          Text(
            'Informasi & Kontak',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          KartuKontak(
            alamat: _alamatUsaha,
            telepon: _teleponUsaha,
            jamOperasional: 'Setiap hari, 08.00 - 22.00 WIB',
            instagram: '@kedairasamedan',
            onTapKontak: (info) => _tampilkanPesan(context, info),
          ),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => _salinAlamat(context),
              icon: const Icon(Icons.copy_outlined),
              label: const Text('Salin Alamat'),
            ),
          ),

          const SizedBox(height: 12),

          // Bagian daftar menu kuliner.
          Container(
            key: _menuSectionKey,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Daftar Menu Andalan',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    _tampilkanPesan(
                      context,
                      'Semua menu dimasak segar sesuai pesanan.',
                    );
                  },
                  child: const Text('Catatan'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          const KartuMenu(
            nama: 'Mie Gomak Kuah Andaliman',
            harga: 22000,
            kategori: 'Makanan Utama',
            deskripsi:
                'Mie lidi khas Sumatera Utara dengan kuah santan rempah dan aroma andaliman.',
          ),
          const SizedBox(height: 8),

          const KartuMenu(
            nama: 'Sate Memeng Medan',
            harga: 32000,
            kategori: 'Makanan Utama',
            deskripsi:
                'Sate daging sapi empuk disajikan dengan bumbu kacang kental dan kuah kecap.',
          ),
          const SizedBox(height: 8),

          const KartuMenu(
            nama: 'Lontong Sayur Medan',
            harga: 18000,
            kategori: 'Sarapan',
            deskripsi:
                'Lontong hangat dengan tauco udang, sayur labu, bihun goreng, dan kerupuk merah.',
          ),
          const SizedBox(height: 8),

          const KartuMenu(
            nama: 'Bolu Meranti Keju',
            harga: 75000,
            kategori: 'Oleh-Oleh',
            deskripsi:
                'Bolu gulung lembut khas Medan dengan isian krim dan parutan keju melimpah.',
          ),
          const SizedBox(height: 8),

          const KartuMenu(
            nama: 'Es Markisa Segar',
            harga: 15000,
            kategori: 'Minuman',
            deskripsi:
                'Minuman sari buah markisa asli Berastagi yang manis asam menyegarkan.',
          ),

          const SizedBox(height: 24),

          Center(
            child: Text(
              'Terima kasih telah mendukung UMKM lokal Kota Medan!',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
