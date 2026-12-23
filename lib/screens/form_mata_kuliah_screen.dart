// Flutter 3.50+ menandai material.dart sebagai deprecated; tugas ini tanpa
// package tambahan, jadi peringatan tersebut diabaikan di file ini.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../models/mata_kuliah.dart';
import '../services/akademik_service.dart';

/// Form dual-mode: [mataKuliah] null = Tambah, terisi = Edit.
class FormMataKuliahScreen extends StatefulWidget {
  final MataKuliah? mataKuliah;

  const FormMataKuliahScreen({super.key, this.mataKuliah});

  @override
  State<FormMataKuliahScreen> createState() => _FormMataKuliahScreenState();
}

class _FormMataKuliahScreenState extends State<FormMataKuliahScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _kode;
  late final TextEditingController _namaMk;
  late final TextEditingController _sks;
  late final TextEditingController _semester;
  late final TextEditingController _dosen;

  bool get _modeEdit => widget.mataKuliah != null;

  @override
  void initState() {
    super.initState();
    final mk = widget.mataKuliah;
    _kode = TextEditingController(text: mk?.kode ?? '');
    _namaMk = TextEditingController(text: mk?.namaMk ?? '');
    _sks = TextEditingController(text: mk?.sks.toString() ?? '');
    _semester = TextEditingController(text: mk?.semester.toString() ?? '');
    _dosen = TextEditingController(text: mk?.dosenPengampu ?? '');
  }

  @override
  void dispose() {
    _kode.dispose();
    _namaMk.dispose();
    _sks.dispose();
    _semester.dispose();
    _dosen.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    final hasil = MataKuliah(
      id:
          widget.mataKuliah?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      kode: _kode.text.trim(),
      namaMk: _namaMk.text.trim(),
      sks: int.parse(_sks.text.trim()),
      semester: int.parse(_semester.text.trim()),
      dosenPengampu: _dosen.text.trim(),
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
        title: Text(_modeEdit ? 'Edit Mata Kuliah' : 'Tambah Mata Kuliah'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _input(_kode, 'Kode', (v) => AkademikService.wajib(v, 'Kode')),
              _input(
                _namaMk,
                'Nama Mata Kuliah',
                (v) => AkademikService.wajib(v, 'Nama Mata Kuliah'),
              ),
              _input(
                _sks,
                'SKS',
                AkademikService.sks,
                keyboard: TextInputType.number,
              ),
              _input(
                _semester,
                'Semester',
                AkademikService.semester,
                keyboard: TextInputType.number,
              ),
              _input(
                _dosen,
                'Dosen Pengampu',
                (v) => AkademikService.wajib(v, 'Dosen Pengampu'),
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
