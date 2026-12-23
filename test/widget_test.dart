// Flutter 3.50+ menandai material.dart sebagai deprecated; tugas ini tanpa
// package tambahan, jadi peringatan tersebut diabaikan di file ini.
// ignore_for_file: deprecated_member_use

import 'package:aplikasi_akademik/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Finder kolom(String label) => find.widgetWithText(TextFormField, label);

Future<void> ketuk(WidgetTester tester, Finder target) async {
  await tester.ensureVisible(target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('tambah: validasi, lalu data valid', (tester) async {
    await tester.pumpWidget(const AplikasiAkademik());
    await ketuk(tester, find.text('Tambah'));

    await ketuk(tester, find.text('Simpan'));
    expect(find.text('NIM wajib diisi'), findsOneWidget);
    expect(find.text('IPK wajib diisi'), findsOneWidget);

    await tester.enterText(kolom('NIM'), '2201999');
    await tester.enterText(kolom('Nama'), 'Dewi Lestari');
    await tester.enterText(kolom('Prodi'), 'Sistem Informasi');
    await tester.enterText(kolom('Semester'), '1');
    await tester.enterText(kolom('Email'), 'dewi@kampus.ac.id');
    await tester.enterText(kolom('IPK'), '5');
    await ketuk(tester, find.text('Simpan'));
    expect(find.text('IPK harus antara 0.0 s.d. 4.0'), findsOneWidget);

    await tester.enterText(kolom('IPK'), '3,5');
    await ketuk(tester, find.text('Simpan'));
    expect(find.text('Dewi Lestari'), findsOneWidget);
  });

  testWidgets('detail dan edit tidak menduplikasi data', (tester) async {
    await tester.pumpWidget(const AplikasiAkademik());
    await ketuk(tester, find.text('Andi Pratama'));
    expect(find.text('3.65'), findsOneWidget);

    await ketuk(tester, find.byTooltip('Edit'));
    expect(find.text('Edit Mahasiswa'), findsOneWidget);
    await tester.enterText(kolom('Nama'), 'Andi Baru');
    await ketuk(tester, find.text('Simpan'));
    expect(find.text('Andi Baru'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Andi Baru'), findsOneWidget);
    expect(find.text('Andi Pratama'), findsNothing);
  });

  testWidgets('hapus: Batal mempertahankan, Hapus membuang', (tester) async {
    await tester.pumpWidget(const AplikasiAkademik());
    await ketuk(tester, find.byTooltip('Hapus Andi Pratama'));
    await ketuk(tester, find.text('Batal'));
    expect(find.text('Andi Pratama'), findsOneWidget);

    await ketuk(tester, find.byTooltip('Hapus Andi Pratama'));
    await ketuk(tester, find.widgetWithText(FilledButton, 'Hapus'));
    expect(find.text('Andi Pratama'), findsNothing);
  });

  testWidgets('live search menyaring nama dan NIM', (tester) async {
    await tester.pumpWidget(const AplikasiAkademik());
    await tester.enterText(find.byType(TextField), '2201002');
    await tester.pump();
    expect(find.text('Siti Rahmawati'), findsOneWidget);
    expect(find.text('Budi Santoso'), findsNothing);
  });
}
