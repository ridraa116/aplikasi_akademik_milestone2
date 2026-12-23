import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';

/// Data awal (seed) dan seluruh validator form.
class AkademikService {
  static List<Mahasiswa> dataMahasiswa() {
    return const [
      Mahasiswa(
        id: 'm1',
        nim: '2201001',
        nama: 'Andi Pratama',
        prodi: 'Sistem Informasi',
        semester: 5,
        email: 'andi@kampus.ac.id',
        ipk: 3.65,
      ),
      Mahasiswa(
        id: 'm2',
        nim: '2201002',
        nama: 'Siti Rahmawati',
        prodi: 'Sistem Informasi',
        semester: 5,
        email: 'siti@kampus.ac.id',
        ipk: 3.82,
      ),
      Mahasiswa(
        id: 'm3',
        nim: '2201003',
        nama: 'Budi Santoso',
        prodi: 'Teknik Informatika',
        semester: 3,
        email: 'budi@kampus.ac.id',
        ipk: 3.20,
      ),
    ].toList(); // toList() membuat salinan yang bisa ditambah/dihapus.
  }

  static List<MataKuliah> dataMataKuliah() {
    return const [
      MataKuliah(
        id: 'k1',
        kode: 'SIF65005',
        namaMk: 'Pemrograman Mobile',
        sks: 3,
        semester: 5,
        dosenPengampu: 'Dosen A',
      ),
      MataKuliah(
        id: 'k2',
        kode: 'SIF65001',
        namaMk: 'Basis Data',
        sks: 3,
        semester: 3,
        dosenPengampu: 'Dosen B',
      ),
      MataKuliah(
        id: 'k3',
        kode: 'SIF65003',
        namaMk: 'Rekayasa Perangkat Lunak',
        sks: 3,
        semester: 5,
        dosenPengampu: 'Dosen C',
      ),
    ].toList();
  }

  // Validator: mengembalikan null jika valid, atau pesan error jika tidak.

  static String? wajib(String? nilai, String label) {
    if (nilai == null || nilai.trim().isEmpty) {
      return '$label wajib diisi';
    }
    return null;
  }

  static String? nim(String? nilai) {
    final kosong = wajib(nilai, 'NIM');
    if (kosong != null) return kosong;
    if (!RegExp(r'^\d{5,15}$').hasMatch(nilai!.trim())) {
      return 'NIM harus 5-15 digit angka';
    }
    return null;
  }

  static String? email(String? nilai) {
    final kosong = wajib(nilai, 'Email');
    if (kosong != null) return kosong;
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(nilai!.trim())) {
      return 'Format email tidak valid';
    }
    return null;
  }

  static String? angkaBulat(String? nilai, String label, int min, int maks) {
    final kosong = wajib(nilai, label);
    if (kosong != null) return kosong;
    final angka = int.tryParse(nilai!.trim());
    if (angka == null || angka < min || angka > maks) {
      return '$label harus angka $min-$maks';
    }
    return null;
  }

  static String? semester(String? nilai) =>
      angkaBulat(nilai, 'Semester', 1, 14);

  static String? sks(String? nilai) => angkaBulat(nilai, 'SKS', 1, 6);

  /// Menerima koma maupun titik sebagai pemisah desimal.
  static double? bacaIpk(String nilai) =>
      double.tryParse(nilai.trim().replaceAll(',', '.'));

  static String? ipk(String? nilai) {
    final kosong = wajib(nilai, 'IPK');
    if (kosong != null) return kosong;
    final angka = bacaIpk(nilai!);
    // Ditulis dengan !(... && ...) agar input "NaN" juga ditolak.
    if (angka == null || !(angka >= 0.0 && angka <= 4.0)) {
      return 'IPK harus antara 0.0 s.d. 4.0';
    }
    return null;
  }
}
