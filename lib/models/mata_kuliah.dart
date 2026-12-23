class MataKuliah {
  final String id;
  final String kode;
  final String namaMk;
  final int sks;
  final int semester;
  final String dosenPengampu;

  const MataKuliah({
    required this.id,
    required this.kode,
    required this.namaMk,
    required this.sks,
    required this.semester,
    required this.dosenPengampu,
  });

  MataKuliah copyWith({
    String? id,
    String? kode,
    String? namaMk,
    int? sks,
    int? semester,
    String? dosenPengampu,
  }) {
    return MataKuliah(
      id: id ?? this.id,
      kode: kode ?? this.kode,
      namaMk: namaMk ?? this.namaMk,
      sks: sks ?? this.sks,
      semester: semester ?? this.semester,
      dosenPengampu: dosenPengampu ?? this.dosenPengampu,
    );
  }

  factory MataKuliah.fromMap(Map<String, dynamic> map) {
    return MataKuliah(
      id: map['id'] as String,
      kode: map['kode'] as String,
      namaMk: map['namaMk'] as String,
      sks: map['sks'] as int,
      semester: map['semester'] as int,
      dosenPengampu: map['dosenPengampu'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'kode': kode,
      'namaMk': namaMk,
      'sks': sks,
      'semester': semester,
      'dosenPengampu': dosenPengampu,
    };
  }
}
