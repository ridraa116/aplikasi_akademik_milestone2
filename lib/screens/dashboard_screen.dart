// Flutter 3.50+ menandai material.dart sebagai deprecated; tugas ini tanpa
// package tambahan, jadi peringatan tersebut diabaikan di file ini.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';
import '../services/akademik_service.dart';
import '../widgets/dialog_hapus.dart';
import '../widgets/kartu_mahasiswa.dart';
import '../widgets/kartu_mata_kuliah.dart';
import '../widgets/keadaan_kosong.dart';
import 'detail_mahasiswa_screen.dart';
import 'form_mahasiswa_screen.dart';
import 'form_mata_kuliah_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Mahasiswa> _mahasiswa = AkademikService.dataMahasiswa();
  final List<MataKuliah> _mataKuliah = AkademikService.dataMataKuliah();
  final _cari = TextEditingController();
  int _tab = 0;

  @override
  void dispose() {
    _cari.dispose();
    super.dispose();
  }

  void _pesan(String teks) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(teks)));
  }

  // ---------- Mahasiswa ----------

  /// Fitur Live Search: saring berdasarkan nama atau NIM.
  List<Mahasiswa> get _hasilCari {
    final kunci = _cari.text.trim().toLowerCase();
    return _mahasiswa
        .where(
          (m) => m.nama.toLowerCase().contains(kunci) || m.nim.contains(kunci),
        )
        .toList();
  }

  /// Dipakai untuk Tambah (lama == null) dan Edit (lama terisi).
  Future<Mahasiswa?> _bukaFormMahasiswa([Mahasiswa? lama]) async {
    final hasil = await Navigator.push<Mahasiswa>(
      context,
      MaterialPageRoute(builder: (_) => FormMahasiswaScreen(mahasiswa: lama)),
    );
    if (hasil == null || !mounted) return null;

    final posisi = _mahasiswa.indexWhere((m) => m.id == hasil.id);
    setState(() {
      if (posisi == -1) {
        _mahasiswa.add(hasil); // Create
      } else {
        _mahasiswa[posisi] = hasil; // Update di posisi yang sama
      }
    });
    _pesan(
      posisi == -1
          ? '${hasil.nama} berhasil ditambahkan'
          : '${hasil.nama} berhasil diperbarui',
    );
    return hasil;
  }

  void _buangMahasiswa(Mahasiswa m) {
    setState(() => _mahasiswa.removeWhere((x) => x.id == m.id));
    _pesan('${m.nama} dihapus');
  }

  Future<void> _hapusMahasiswa(Mahasiswa m) async {
    final yakin = await konfirmasiHapus(context, m.nama);
    if (!yakin || !mounted) return;
    _buangMahasiswa(m);
  }

  Future<void> _bukaDetail(Mahasiswa m) async {
    final dihapus = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            DetailMahasiswaScreen(mahasiswa: m, onEdit: _bukaFormMahasiswa),
      ),
    );
    if (dihapus != true || !mounted) return;
    _buangMahasiswa(m);
  }

  // ---------- Mata Kuliah ----------

  Future<void> _bukaFormMataKuliah([MataKuliah? lama]) async {
    final hasil = await Navigator.push<MataKuliah>(
      context,
      MaterialPageRoute(builder: (_) => FormMataKuliahScreen(mataKuliah: lama)),
    );
    if (hasil == null || !mounted) return;

    final posisi = _mataKuliah.indexWhere((mk) => mk.id == hasil.id);
    setState(() {
      if (posisi == -1) {
        _mataKuliah.add(hasil);
      } else {
        _mataKuliah[posisi] = hasil;
      }
    });
    _pesan(
      posisi == -1
          ? '${hasil.namaMk} berhasil ditambahkan'
          : '${hasil.namaMk} berhasil diperbarui',
    );
  }

  Future<void> _hapusMataKuliah(MataKuliah mk) async {
    final yakin = await konfirmasiHapus(context, mk.namaMk);
    if (!yakin || !mounted) return;
    setState(() => _mataKuliah.removeWhere((x) => x.id == mk.id));
    _pesan('${mk.namaMk} dihapus');
  }

  // ---------- Tampilan ----------

  Widget _tabMahasiswa() {
    final daftar = _hasilCari;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _cari,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Cari nama atau NIM',
              prefixIcon: const Icon(Icons.search),
              border: const OutlineInputBorder(),
              suffixIcon: _cari.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Bersihkan pencarian',
                      icon: const Icon(Icons.clear),
                      onPressed: () => setState(_cari.clear),
                    ),
            ),
          ),
        ),
        Expanded(
          child: daftar.isEmpty
              ? KeadaanKosong(
                  pesan: _mahasiswa.isEmpty
                      ? 'Belum ada data mahasiswa.\nTekan Tambah untuk mengisi.'
                      : 'Mahasiswa tidak ditemukan.',
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 88),
                  itemCount: daftar.length,
                  itemBuilder: (context, i) {
                    final m = daftar[i];
                    return KartuMahasiswa(
                      mahasiswa: m,
                      onTap: () => _bukaDetail(m),
                      onEdit: () => _bukaFormMahasiswa(m),
                      onHapus: () => _hapusMahasiswa(m),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _tabMataKuliah() {
    if (_mataKuliah.isEmpty) {
      return const KeadaanKosong(
        pesan: 'Belum ada data mata kuliah.\nTekan Tambah untuk mengisi.',
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
      itemCount: _mataKuliah.length,
      itemBuilder: (context, i) {
        final mk = _mataKuliah[i];
        return KartuMataKuliah(
          mataKuliah: mk,
          onEdit: () => _bukaFormMataKuliah(mk),
          onHapus: () => _hapusMataKuliah(mk),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aplikasi Akademik')),
      body: _tab == 0 ? _tabMahasiswa() : _tabMataKuliah(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            _tab == 0 ? _bukaFormMahasiswa() : _bukaFormMataKuliah(),
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.people), label: 'Mahasiswa'),
          NavigationDestination(icon: Icon(Icons.book), label: 'Mata Kuliah'),
        ],
      ),
    );
  }
}
