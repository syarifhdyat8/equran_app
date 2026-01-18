class SurahSummary {
  final int nomor;
  final String nama;       // Arab
  final String namaLatin;  // Latin
  final int jumlahAyat;
  final String tempatTurun;
  final String arti;
  final String deskripsi;
  final Map<String, String> audioFull; // "01".."06"

  SurahSummary({
    required this.nomor,
    required this.nama,
    required this.namaLatin,
    required this.jumlahAyat,
    required this.tempatTurun,
    required this.arti,
    required this.deskripsi,
    required this.audioFull,
  });

  factory SurahSummary.fromJson(Map<String, dynamic> json) {
    final af = (json['audioFull'] is Map) ? (json['audioFull'] as Map) : <dynamic, dynamic>{};
    return SurahSummary(
      nomor: (json['nomor'] ?? 0) as int,
      nama: (json['nama'] ?? '') as String,
      namaLatin: (json['namaLatin'] ?? '') as String,
      jumlahAyat: (json['jumlahAyat'] ?? 0) as int,
      tempatTurun: (json['tempatTurun'] ?? '') as String,
      arti: (json['arti'] ?? '') as String,
      deskripsi: (json['deskripsi'] ?? '') as String,
      audioFull: af.map((k, v) => MapEntry(k.toString(), v.toString())),
    );
  }
}
