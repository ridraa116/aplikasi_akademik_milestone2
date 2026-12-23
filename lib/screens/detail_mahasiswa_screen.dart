// Flutter 3.50+ menandai material.dart sebagai deprecated; tugas ini tanpa
// package tambahan, jadi peringatan tersebut diabaikan di file ini.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';
import '../widgets/baris_info.dart';
import '../widgets/dialog_hapus.dart';

/// Ditutup dengan nilai true jika pengguna mengonfirmasi hapus.
class DetailMahasiswaScreen extends StatefulWidget {
  final Mahasiswa mahasiswa;

  /// Membuka form edit; mengembalikan data baru, atau null jika dibatalkan.
  final Future<Mahasiswa?> Function(Mahasiswa) onEdit;

  const DetailMahasiswaScreen({
    super.key,
    required this.mahasiswa,
    required this.onEdit,
  });

  @override
  State<DetailMahasiswaScreen> createState() => _DetailMahasiswaScreenState();
}

class _DetailMahasiswaScreenState extends State<DetailMahasiswaScreen> {
  late Mahasiswa _data;

  @override
  void initState() {
    super.initState();
    _data = widget.mahasiswa;
  }

  Future<void> _edit() async {
    final baru = await widget.onEdit(_data);
    if (baru == null || !mounted) return;
    setState(() => _data = baru);
  }

  Future<void> _hapus() async {
    final yakin = await konfirmasiHapus(context, _data.nama);
    if (!yakin || !mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Mahasiswa'),
        actions: [
          IconButton(
            tooltip: 'Edit',
            icon: const Icon(Icons.edit),
            onPressed: _edit,
          ),
          IconButton(
            tooltip: 'Hapus',
            icon: const Icon(Icons.delete),
            onPressed: _hapus,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BarisInfo(ikon: Icons.badge, label: 'NIM', isi: _data.nim),
          BarisInfo(ikon: Icons.person, label: 'Nama', isi: _data.nama),
          BarisInfo(ikon: Icons.school, label: 'Prodi', isi: _data.prodi),
          BarisInfo(
            ikon: Icons.calendar_month,
            label: 'Semester',
            isi: '${_data.semester}',
          ),
          BarisInfo(ikon: Icons.email, label: 'Email', isi: _data.email),
          BarisInfo(
            ikon: Icons.star,
            label: 'IPK',
            isi: _data.ipk.toStringAsFixed(2),
          ),
        ],
      ),
    );
  }
}
