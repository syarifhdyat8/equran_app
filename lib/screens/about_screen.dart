import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  static const routeName = '/about';
  const AboutScreen({super.key});

  // GANTI DATA DI SINI
  static const String developerName = 'Syarif Hidayatullah';
  static const String npm = '2310020001';
  static const String kelas = '5A SI Nonreg';
  static const String kontak = 'Syarif@contoh.com';
  static const String alamat = 'Banjarmasin';

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2E7D32);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: green,
        foregroundColor: Colors.white,
        title: const Text('About'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
        children: [
          Card(
            elevation: 0.8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
              child: Column(
                children: [
                  CircleAvatar(
  radius: 44,
  backgroundImage: const AssetImage('assets/images/fotosaya.jpeg'),
),

                  const SizedBox(height: 12),
                  Text(
                    developerName,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Developer E-Quran App',
                    style: TextStyle(color: Colors.black.withOpacity(0.6)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _InfoTile(icon: Icons.badge_outlined, label: 'NPM', value: npm),
          _InfoTile(icon: Icons.class_outlined, label: 'Kelas', value: kelas),
          _InfoTile(icon: Icons.contact_phone_outlined, label: 'Kontak', value: kontak),
          _InfoTile(icon: Icons.location_on_outlined, label: 'Alamat', value: alamat),
          const SizedBox(height: 16),
          Card(
            elevation: 0.6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Aplikasi ini dibuat untuk menampilkan daftar surah, detail ayat (Arab, Latin, Terjemah) '
                'serta audio dengan pilihan qori.',
                style: TextStyle(height: 1.45),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2E7D32);

    return Card(
      elevation: 0.6,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: green.withOpacity(0.12),
          child: Icon(icon, color: green),
        ),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text(value),
      ),
    );
  }
}
