// Flutter 3.50+ menandai material.dart sebagai deprecated; tugas ini tanpa
// package tambahan, jadi peringatan tersebut diabaikan di file ini.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';
import '../services/akademik_service.dart';

/// Form dual-mode: [mahasiswa] null = Tambah, terisi = Edit.
class FormMahasiswaScreen extends StatefulWidget {
  final Mahasiswa? mahasiswa;

  const FormMahasiswaScreen({super.key, this.mahasiswa});

  @override
  State<FormMahasiswaScreen> createState() => _FormMahasiswaScreenState();
}

class _FormMahasiswaScreenState extends State<FormMahasiswaScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nim;
  late final TextEditingController _nama;
  late final TextEditingController _prodi;
  late final TextEditingController _semester;
  late final TextEditingController _email;
  late final TextEditingController _ipk;

  bool get _modeEdit => widget.mahasiswa != null;

  @override
  void initState() {
    super.initState();
    final m = widget.mahasiswa;
    _nim = TextEditingController(text: m?.nim ?? '');
    _nama = TextEditingController(text: m?.nama ?? '');
    _prodi = TextEditingController(text: m?.prodi ?? '');
    _semester = TextEditingController(text: m?.semester.toString() ?? '');
    _email = TextEditingController(text: m?.email ?? '');
    _ipk = TextEditingController(text: m?.ipk.toString() ?? '');
  }

  @override
  void dispose() {
    _nim.dispose();
    _nama.dispose();
    _prodi.dispose();
    _semester.dispose();
    _email.dispose();
    _ipk.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    final hasil = Mahasiswa(
      // Saat edit, id lama dipertahankan agar data tidak menjadi ganda.
      id:
          widget.mahasiswa?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      nim: _nim.text.trim(),
      nama: _nama.text.trim(),
      prodi: _prodi.text.trim(),
      semester: int.parse(_semester.text.trim()),
      email: _email.text.trim(),
      ipk: AkademikService.bacaIpk(_ipk.text)!,
    );
    Navigator.pop(context, hasil);
  }

  Widget _input(
    TextEditingController controller,
    String label,
    String? Function(String?) validator, {
    TextInputType? keyboard,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_modeEdit ? 'Edit Mahasiswa' : 'Tambah Mahasiswa'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _input(
                _nim,
                'NIM',
                AkademikService.nim,
                keyboard: TextInputType.number,
              ),
              _input(_nama, 'Nama', (v) => AkademikService.wajib(v, 'Nama')),
              _input(_prodi, 'Prodi', (v) => AkademikService.wajib(v, 'Prodi')),
              _input(
                _semester,
                'Semester',
                AkademikService.semester,
                keyboard: TextInputType.number,
              ),
              _input(
                _email,
                'Email',
                AkademikService.email,
                keyboard: TextInputType.emailAddress,
              ),
              _input(
                _ipk,
                'IPK',
                AkademikService.ipk,
                keyboard: const TextInputType.numberWithOptions(decimal: true),
              ),
              FilledButton.icon(
                onPressed: _simpan,
                icon: const Icon(Icons.save),
                label: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
