import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/surah_summary.dart';
import '../models/surah_detail.dart';

class EquranApi {
  static const String _baseUrl = 'https://equran.id/api/v2';

  Future<List<SurahSummary>> fetchSurahList() async {
    final uri = Uri.parse('$_baseUrl/surat');
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('HTTP ${res.statusCode} saat ambil daftar surah');
    }

    final decoded = jsonDecode(res.body);

    // v2 wrapper: {code, message, data}
    final int code = decoded['code'] ?? 0;
    if (code != 200) {
      throw Exception(decoded['message'] ?? 'Gagal mengambil data');
    }

    final List data = decoded['data'] as List;
    return data.map((e) => SurahSummary.fromJson(e)).toList();
  }

  Future<SurahDetail> fetchSurahDetail(int nomorSurah) async {
    final uri = Uri.parse('$_baseUrl/surat/$nomorSurah');
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('HTTP ${res.statusCode} saat ambil detail surah');
    }

    final decoded = jsonDecode(res.body);

    final int code = decoded['code'] ?? 0;
    if (code != 200) {
      throw Exception(decoded['message'] ?? 'Gagal mengambil data');
    }

    final data = decoded['data'];
    return SurahDetail.fromJson(data);
  }
}
