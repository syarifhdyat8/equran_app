import 'package:flutter/material.dart';
import '../models/surah_detail.dart';

class AyahCard extends StatelessWidget {
  final Ayah ayah;
  final bool isPlaying;
  final VoidCallback onPlayPause;

  const AyahCard({
    super.key,
    required this.ayah,
    required this.isPlaying,
    required this.onPlayPause,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.8,
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  child: Text(
                    ayah.nomorAyat.toString(),
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: isPlaying ? 'Pause' : 'Play',
                  onPressed: onPlayPause,
                  icon: Icon(isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              ayah.teksArab,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 24,
                height: 1.7,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              ayah.teksLatin,
              style: TextStyle(
                fontSize: 13,
                fontStyle: FontStyle.italic,
                color: Colors.black.withOpacity(0.65),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              ayah.teksIndonesia,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
