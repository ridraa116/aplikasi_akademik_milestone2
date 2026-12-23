class Mahasiswa {
  final String id;
  final String nim;
  final String nama;
  final String prodi;
  final int semester;
  final String email;
  final double ipk;

  const Mahasiswa({
    required this.id,
    required this.nim,
    required this.nama,
    required this.prodi,
    required this.semester,
    required this.email,
    required this.ipk,
  });

  Mahasiswa copyWith({
    String? id,
    String? nim,
    String? nama,
    String? prodi,
    int? semester,
    String? email,
    double? ipk,
  }) {
    return Mahasiswa(
      id: id ?? this.id,
      nim: nim ?? this.nim,
      nama: nama ?? this.nama,
      prodi: prodi ?? this.prodi,
      semester: semester ?? this.semester,
      email: email ?? this.email,
      ipk: ipk ?? this.ipk,
    );
  }

  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      id: map['id'] as String,
      nim: map['nim'] as String,
      nama: map['nama'] as String,
      prodi: map['prodi'] as String,
      semester: map['semester'] as int,
      email: map['email'] as String,
      // num dipakai agar nilai 4 (int) maupun 3.5 (double) sama-sama diterima.
      ipk: (map['ipk'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nim': nim,
      'nama': nama,
      'prodi': prodi,
      'semester': semester,
      'email': email,
      'ipk': ipk,
    };
  }
}
