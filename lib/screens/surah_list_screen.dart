import 'package:flutter/material.dart';
import '../services/equran_api.dart';
import '../models/surah_summary.dart';
import 'surah_detail_screen.dart';
import 'about_screen.dart';

class SurahListScreen extends StatefulWidget {
  static const routeName = '/surahList';
  const SurahListScreen({super.key});

  @override
  State<SurahListScreen> createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> {
  final _api = EquranApi();
  final _search = TextEditingController();

  late Future<List<SurahSummary>> _future;
  List<SurahSummary> _all = [];
  List<SurahSummary> _filtered = [];

  @override
  void initState() {
    super.initState();
    _future = _load();
    _search.addListener(_applyFilter);
  }

  Future<List<SurahSummary>> _load() async {
    final data = await _api.fetchSurahList();
    _all = data;
    _filtered = data;
    return data;
  }

  void _applyFilter() {
    final q = _search.text.trim().toLowerCase();
    if (q.isEmpty) {
      setState(() => _filtered = _all);
      return;
    }
    setState(() {
      _filtered = _all.where((s) {
        return s.nomor.toString() == q ||
            s.namaLatin.toLowerCase().contains(q) ||
            s.arti.toLowerCase().contains(q) ||
            s.tempatTurun.toLowerCase().contains(q);
      }).toList();
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2E7D32);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: green,
        foregroundColor: Colors.white,
        title: const Text('Daftar Surah'),
        actions: [
          IconButton(
            tooltip: 'About',
            onPressed: () => Navigator.pushNamed(context, AboutScreen.routeName),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: FutureBuilder<List<SurahSummary>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return _ErrorView(
              message: snap.error.toString(),
              onRetry: () => setState(() => _future = _load()),
            );
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                child: TextField(
                  controller: _search,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: 'Cari surah: nomor / nama / arti / tempat turun',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _filtered.length,
                  itemBuilder: (context, i) {
                    final s = _filtered[i];
                    return Card(
                      elevation: 0.6,
                      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: ListTile(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            SurahDetailScreen.routeName,
                            arguments: s.nomor,
                          );
                        },
                        leading: CircleAvatar(
                          backgroundColor: green.withOpacity(0.12),
                          foregroundColor: green,
                          child: Text(
                            s.nomor.toString(),
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                        title: Text(
                          s.namaLatin,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text('${s.jumlahAyat} Ayat · ${s.tempatTurun} · ${s.arti}'),
                        ),
                        trailing: Text(
                          s.nama,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 52),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(height: 1.4),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba lagi'),
            ),
          ],
        ),
      ),
    );
  }
}
