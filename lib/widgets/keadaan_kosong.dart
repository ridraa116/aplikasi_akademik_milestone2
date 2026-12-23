// Flutter 3.50+ menandai material.dart sebagai deprecated; tugas ini tanpa
// package tambahan, jadi peringatan tersebut diabaikan di file ini.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// Tampilan ramah saat daftar kosong.
class KeadaanKosong extends StatelessWidget {
  final String pesan;

  const KeadaanKosong({super.key, required this.pesan});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.inbox_outlined, size: 72, color: Colors.grey),
          const SizedBox(height: 12),
          Text(pesan, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
