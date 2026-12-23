// Flutter 3.50+ menandai material.dart sebagai deprecated; tugas ini tanpa
// package tambahan, jadi peringatan tersebut diabaikan di file ini.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';

class KartuMahasiswa extends StatelessWidget {
  final Mahasiswa mahasiswa;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onHapus;

  const KartuMahasiswa({
    super.key,
    required this.mahasiswa,
    required this.onTap,
    required this.onEdit,
    required this.onHapus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(child: Text(mahasiswa.nama[0].toUpperCase())),
        title: Text(mahasiswa.nama),
        subtitle: Text('${mahasiswa.nim} • ${mahasiswa.prodi}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Edit ${mahasiswa.nama}',
              icon: const Icon(Icons.edit),
              onPressed: onEdit,
            ),
            IconButton(
              tooltip: 'Hapus ${mahasiswa.nama}',
              icon: const Icon(Icons.delete),
              onPressed: onHapus,
            ),
          ],
        ),
      ),
    );
  }
}
