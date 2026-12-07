import 'package:material_ui/material_ui.dart';

/// Widget Stateful kecil untuk menandai menu sebagai favorit.
/// Hanya widget ini yang dibangun ulang saat pengguna menekan ikon hati.
class TombolFavorit extends StatefulWidget {
  final String namaMenu;

  const TombolFavorit({super.key, required this.namaMenu});

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _isFavorit = false;

  void _ubahFavorit() {
    setState(() {
      _isFavorit = !_isFavorit;
    });

    final pesan = _isFavorit
        ? '${widget.namaMenu} ditambahkan ke favorit'
        : '${widget.namaMenu} dihapus dari favorit';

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

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return IconButton(
      tooltip: _isFavorit ? 'Hapus dari favorit' : 'Tambah ke favorit',
      onPressed: _ubahFavorit,
      icon: Icon(_isFavorit ? Icons.favorite : Icons.favorite_border),
      color: _isFavorit ? colorScheme.error : colorScheme.onSurfaceVariant,
    );
  }
}
