import 'package:material_ui/material_ui.dart';

/// Kartu informasi kontak UMKM menggunakan Card dan ListTile (4 baris).
class KartuKontak extends StatelessWidget {
  final String alamat;
  final String telepon;
  final String jamOperasional;
  final String instagram;
  final ValueChanged<String>? onTapKontak;

  const KartuKontak({
    super.key,
    required this.alamat,
    required this.telepon,
    required this.jamOperasional,
    required this.instagram,
    this.onTapKontak,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.location_on_outlined),
            title: const Text('Alamat'),
            subtitle: Text(alamat),
            onTap: () => onTapKontak?.call('Lokasi: $alamat'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.phone_outlined),
            title: const Text('Telepon / WhatsApp'),
            subtitle: Text(telepon),
            onTap: () => onTapKontak?.call('Nomor kontak: $telepon'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.access_time_outlined),
            title: const Text('Jam Operasional'),
            subtitle: Text(jamOperasional),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.alternate_email),
            title: const Text('Instagram'),
            subtitle: Text(instagram),
            onTap: () => onTapKontak?.call('Instagram: $instagram'),
          ),
        ],
      ),
    );
  }
}
