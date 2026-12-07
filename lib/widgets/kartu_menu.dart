import 'package:material_ui/material_ui.dart';

import 'tombol_favorit.dart';

/// Widget buatan sendiri untuk menampilkan satu item menu kuliner.
/// StatelessWidget karena data menu bersifat immutable; interaksi favorit
/// dipisahkan ke widget Stateful kecil [TombolFavorit].
class KartuMenu extends StatelessWidget {
  final String nama;
  final int harga;
  final String kategori;
  final String deskripsi;

  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
    this.deskripsi = '',
  });

  String _formatHarga(int nominal) {
    final String angka = nominal.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match.group(1) ?? ''}.',
    );
    return 'Rp$angka';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Chip(
                    label: Text(kategori),
                    avatar: const Icon(Icons.local_dining, size: 16),
                  ),
                  if (deskripsi.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      deskripsi,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Text(
                    _formatHarga(harga),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            TombolFavorit(namaMenu: nama),
          ],
        ),
      ),
    );
  }
}
