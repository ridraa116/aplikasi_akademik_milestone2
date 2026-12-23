// Flutter 3.50+ menandai material.dart sebagai deprecated; tugas ini tanpa
// package tambahan, jadi peringatan tersebut diabaikan di file ini.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// Satu baris biodata: ikon, label, dan isi.
class BarisInfo extends StatelessWidget {
  final IconData ikon;
  final String label;
  final String isi;

  const BarisInfo({
    super.key,
    required this.ikon,
    required this.label,
    required this.isi,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(ikon),
      title: Text(label, style: Theme.of(context).textTheme.labelMedium),
      subtitle: Text(isi, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}
