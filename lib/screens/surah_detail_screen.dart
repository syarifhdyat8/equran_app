import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

import '../services/equran_api.dart';
import '../models/surah_detail.dart';
import '../widgets/ayah_card.dart';

class SurahDetailScreen extends StatefulWidget {
  static const routeName = '/detail';
  final int nomorSurah;

  const SurahDetailScreen({super.key, required this.nomorSurah});

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  final _api = EquranApi();
  late Future<SurahDetail> _future;

  // Audio
  final AudioPlayer _player = AudioPlayer();
  String _selectedQari = '05'; // default: Misyari
  String? _currentUrl;
  int? _playingAyah; // null berarti full surah

  static const Map<String, String> qariNames = {
    '01': 'Abdullah Al-Juhany',
    '02': 'Abdul Muhsin Al-Qasim',
    '03': 'Abdurrahman As-Sudais',
    '04': 'Ibrahim Al-Dossari',
    '05': 'Misyari Rasyid Al-Afasy',
    '06': 'Yasser Al-Dosari',
  };

  @override
  void initState() {
    super.initState();
    _future = _api.fetchSurahDetail(widget.nomorSurah);

    _player.onPlayerComplete.listen((_) {
      if (!mounted) return;
      setState(() {
        _currentUrl = null;
        _playingAyah = null;
      });
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _togglePlayUrl(String url, {int? ayahNumber}) async {
    try {
      if (_currentUrl == url && _player.state == PlayerState.playing) {
        await _player.pause();
        setState(() {});
        return;
      }

      if (_currentUrl == url && _player.state == PlayerState.paused) {
        await _player.resume();
        setState(() {});
        return;
      }

      await _player.stop();
      await _player.play(UrlSource(url));

      setState(() {
        _currentUrl = url;
        _playingAyah = ayahNumber; // null = full surah
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memutar audio: $e')),
      );
    }
  }

  bool _isPlayingThis(String url) =>
      _currentUrl == url && _player.state == PlayerState.playing;

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2E7D32);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: green,
        foregroundColor: Colors.white,
        title: Text('Surah ${widget.nomorSurah}'),
      ),
      body: FutureBuilder<SurahDetail>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  snap.error.toString(),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final surah = snap.data!;
          final fullUrl = surah.audioFull[_selectedQari];

          return ListView(
            children: [
              _HeaderCard(
                surah: surah,
                selectedQari: _selectedQari,
                onQariChanged: (v) => setState(() => _selectedQari = v),
                fullUrl: fullUrl,
                isPlayingFull: fullUrl != null && _playingAyah == null && _isPlayingThis(fullUrl),
                onPlayFull: () {
                  if (fullUrl == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Audio surat tidak tersedia')),
                    );
                    return;
                  }
                  _togglePlayUrl(fullUrl);
                },
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 10, 16, 6),
                child: Text(
                  'Daftar Ayat',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                ),
              ),
              ...surah.ayat.map((a) {
                final ayahUrl = a.audio[_selectedQari];
                final isPlaying = ayahUrl != null && _playingAyah == a.nomorAyat && _isPlayingThis(ayahUrl);

                return AyahCard(
                  ayah: a,
                  isPlaying: isPlaying,
                  onPlayPause: () {
                    if (ayahUrl == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Audio ayat ${a.nomorAyat} tidak tersedia')),
                      );
                      return;
                    }
                    _togglePlayUrl(ayahUrl, ayahNumber: a.nomorAyat);
                  },
                );
              }).toList(),
              const SizedBox(height: 18),
            ],
          );
        },
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  final SurahDetail surah;
  final String selectedQari;
  final ValueChanged<String> onQariChanged;
  final String? fullUrl;
  final bool isPlayingFull;
  final VoidCallback onPlayFull;

  const _HeaderCard({
    required this.surah,
    required this.selectedQari,
    required this.onQariChanged,
    required this.fullUrl,
    required this.isPlayingFull,
    required this.onPlayFull,
  });

  static const Map<String, String> qariNames = {
    '01': 'Abdullah Al-Juhany',
    '02': 'Abdul Muhsin Al-Qasim',
    '03': 'Abdurrahman As-Sudais',
    '04': 'Ibrahim Al-Dossari',
    '05': 'Misyari Rasyid Al-Afasy',
    '06': 'Yasser Al-Dosari',
  };

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2E7D32);

    return Card(
      elevation: 0.8,
      margin: const EdgeInsets.fromLTRB(14, 14, 14, 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              surah.nama,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              surah.namaLatin,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black.withOpacity(0.65)),
            ),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                _Chip(text: '${surah.jumlahAyat} Ayat'),
                _Chip(text: surah.tempatTurun),
                _Chip(text: surah.arti),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.headphones, size: 18, color: green),
                const SizedBox(width: 8),
                const Text('Dengarkan Surat', style: TextStyle(fontWeight: FontWeight.w800)),
                const Spacer(),
                IconButton(
                  onPressed: onPlayFull,
                  icon: Icon(isPlayingFull ? Icons.pause_circle_filled : Icons.play_circle_fill),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Text('Qori', style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedQari,
                    isExpanded: true,
                    items: qariNames.entries
                        .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                        .toList(),
                    onChanged: (v) => onQariChanged(v ?? '05'),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: const Text('Deskripsi Surat', style: TextStyle(fontWeight: FontWeight.w800)),
              childrenPadding: const EdgeInsets.only(bottom: 10),
              children: [
                Text(
                  surah.deskripsi,
                  style: const TextStyle(height: 1.45),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  const _Chip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF2E7D32).withOpacity(0.10),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
          color: Color(0xFF2E7D32),
          fontSize: 12,
        ),
      ),
    );
  }
}
