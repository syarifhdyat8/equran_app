class SurahDetail {
  final int nomor;
  final String nama;
  final String namaLatin;
  final int jumlahAyat;
  final String tempatTurun;
  final String arti;
  final String deskripsi;
  final Map<String, String> audioFull;
  final List<Ayah> ayat;

  SurahDetail({
    required this.nomor,
    required this.nama,
    required this.namaLatin,
    required this.jumlahAyat,
    required this.tempatTurun,
    required this.arti,
    required this.deskripsi,
    required this.audioFull,
    required this.ayat,
  });

  factory SurahDetail.fromJson(Map<String, dynamic> json) {
    final af = (json['audioFull'] is Map) ? (json['audioFull'] as Map) : <dynamic, dynamic>{};
    final List ayatList = (json['ayat'] is List) ? (json['ayat'] as List) : <dynamic>[];

    return SurahDetail(
      nomor: (json['nomor'] ?? 0) as int,
      nama: (json['nama'] ?? '') as String,
      namaLatin: (json['namaLatin'] ?? '') as String,
      jumlahAyat: (json['jumlahAyat'] ?? 0) as int,
      tempatTurun: (json['tempatTurun'] ?? '') as String,
      arti: (json['arti'] ?? '') as String,
      deskripsi: (json['deskripsi'] ?? '') as String,
      audioFull: af.map((k, v) => MapEntry(k.toString(), v.toString())),
      ayat: ayatList.map((e) => Ayah.fromJson(e)).toList(),
    );
  }
}

class Ayah {
  final int nomorAyat;
  final String teksArab;
  final String teksLatin;
  final String teksIndonesia;
  final Map<String, String> audio; // "01".."06"

  Ayah({
    required this.nomorAyat,
    required this.teksArab,
    required this.teksLatin,
    required this.teksIndonesia,
    required this.audio,
  });

  factory Ayah.fromJson(Map<String, dynamic> json) {
    // dibuat agak fleksibel kalau field sedikit beda
    final n = (json['nomorAyat'] ?? json['nomor'] ?? 0) as int;
    final au = (json['audio'] is Map) ? (json['audio'] as Map) : <dynamic, dynamic>{};

    return Ayah(
      nomorAyat: n,
      teksArab: (json['teksArab'] ?? json['arab'] ?? '') as String,
      teksLatin: (json['teksLatin'] ?? json['latin'] ?? '') as String,
      teksIndonesia: (json['teksIndonesia'] ?? json['terjemahan'] ?? '') as String,
      audio: au.map((k, v) => MapEntry(k.toString(), v.toString())),
    );
  }
}
