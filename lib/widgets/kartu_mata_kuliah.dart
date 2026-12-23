// Flutter 3.50+ menandai material.dart sebagai deprecated; tugas ini tanpa
// package tambahan, jadi peringatan tersebut diabaikan di file ini.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../models/mata_kuliah.dart';

class KartuMataKuliah extends StatelessWidget {
  final MataKuliah mataKuliah;
  final VoidCallback onEdit;
  final VoidCallback onHapus;

  const KartuMataKuliah({
    super.key,
    required this.mataKuliah,
    required this.onEdit,
    required this.onHapus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.book)),
        title: Text(mataKuliah.namaMk),
        subtitle: Text(
          '${mataKuliah.kode} • ${mataKuliah.sks} SKS • '
          'Semester ${mataKuliah.semester}\n${mataKuliah.dosenPengampu}',
        ),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Edit ${mataKuliah.namaMk}',
              icon: const Icon(Icons.edit),
              onPressed: onEdit,
            ),
            IconButton(
              tooltip: 'Hapus ${mataKuliah.namaMk}',
              icon: const Icon(Icons.delete),
              onPressed: onHapus,
            ),
          ],
        ),
      ),
    );
  }
}
