import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tugas_rutin_5_umkm_medan/widgets/kartu_menu.dart';
import 'package:tugas_rutin_5_umkm_medan/widgets/tombol_favorit.dart';

void main() {
  testWidgets('Ikon favorit berubah saat tombol ditekan dan menampilkan SnackBar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: TombolFavorit(namaMenu: 'Mie Gomak Kuah Andaliman'),
        ),
      ),
    );

    // Kondisi awal: ikon hati kosong.
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

    // Tekan pertama: berubah menjadi favorit dan menampilkan SnackBar.
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNothing);~
    expect(
      find.text('Mie Gomak Kuah Andaliman ditambahkan ke favorit'),
      findsOneWidget,
    );

    // Tekan kedua: kembali menjadi tidak favorit.
    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pump();

    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);
    expect(
      find.text('Mie Gomak Kuah Andaliman dihapus dari favorit'),
      findsOneWidget,
    );
  });

  testWidgets('KartuMenu menampilkan nama, kategori Chip, harga, dan tombol favorit', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: KartuMenu(
            nama: 'Sate Memeng Medan',
            harga: 32000,
            kategori: 'Makanan Utama',
            deskripsi: 'Sate daging sapi empuk dengan bumbu kacang kental.',
          ),
        ),
      ),
    );

    expect(find.text('Sate Memeng Medan'), findsOneWidget);
    expect(find.text('Rp32.000'), findsOneWidget);
    expect(find.byType(Chip), findsOneWidget);
    expect(find.text('Makanan Utama'), findsOneWidget);
    expect(find.byType(TombolFavorit), findsOneWidget);
  });
}
