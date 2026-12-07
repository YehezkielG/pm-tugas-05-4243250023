import 'package:material_ui/material_ui.dart';

/// Bagian kepala halaman usaha berisi foto, nama usaha, deskripsi singkat,
/// serta tombol aksi utama menggunakan komponen Material 3.
class HeaderUsaha extends StatelessWidget {
  final String nama;
  final String tagline;
  final String deskripsi;
  final String imageUrl;
  final VoidCallback onLihatMenu;
  final VoidCallback onHubungi;

  const HeaderUsaha({
    super.key,
    required this.nama,
    required this.tagline,
    required this.deskripsi,
    required this.imageUrl,
    required this.onLihatMenu,
    required this.onHubungi,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            height: 195,
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: colorScheme.surfaceContainerHighest,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.restaurant,
                    size: 64,
                    color: colorScheme.primary,
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tagline,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  nama,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  deskripsi,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: onHubungi,
                      icon: const Icon(Icons.phone_outlined),
                      label: const Text('Hubungi Kami'),
                    ),
                    OutlinedButton.icon(
                      onPressed: onLihatMenu,
                      icon: const Icon(Icons.restaurant_menu),
                      label: const Text('Lihat Menu'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
