import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sp_ispa/core/theme.dart';
import 'package:sp_ispa/models/history_entry.dart';
import 'package:sp_ispa/providers/app_providers.dart';
import 'package:sp_ispa/widgets/blur_background.dart';
import 'package:sp_ispa/widgets/bottom_nav.dart';
import 'package:sp_ispa/widgets/glass_app_bar.dart';
import 'package:sp_ispa/widgets/glass_card.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GlassAppBar(title: 'Tentang'),
      body: BlurBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: const AboutContent(),
        ),
      ),
      bottomNavigationBar: const BottomNav(index: 2),
    );
  }
}

/// Konten Tentang dipakai ulang oleh layout web.
class AboutContent extends ConsumerWidget {
  const AboutContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<HistoryEntry>> riwayat = ref.watch(historyProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Tentang SP ISPA', style: AppText.title),
              const SizedBox(height: 10),
              Text(
                'Sistem pakar diagnosa Infeksi Saluran Pernafasan Akut (ISPA) '
                'menggunakan logika fuzzy metode Mamdani. Form terdiri dari '
                '13 pertanyaan untuk 6 penyakit.',
                style: AppText.body,
              ),
              const SizedBox(height: 12),
              Text(
                'Acuan: Eriz Pramuditya Wiweka, Universitas Tanjungpura — '
                '"Sistem Pakar Diagnosa ISPA Menggunakan Logika Fuzzy".',
                style: AppText.caption,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Cara membaca hasil', style: AppText.title),
              const SizedBox(height: 10),
              Text(
                'Nilai kedekatan berada pada skala 0–1. Sesuai jurnal, '
                'nilai TEREKECIL adalah yang paling dekat dengan gejala Anda — '
                'skor tidak dibalik. Nilai ini dihitung dari nilai inferensi: '
                'kedekatan = 1 − inferensi. Contoh jurnal: inferensi 0,25 '
                'menghasilkan kedekatan 0,75, sedangkan Pneumonia dengan '
                'inferensi 0,50 menghasilkan kedekatan 0,50.',
                style: AppText.body,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text('Riwayat konsultasi', style: AppText.title),
                  ),
                  Tooltip(
                    message: 'Hapus semua riwayat',
                    child: Semantics(
                      button: true,
                      label: 'Hapus semua riwayat',
                      child: IconButton(
                        icon: const Icon(Icons.delete_outline,
                            color: AppColors.secondary),
                        onPressed: () =>
                            ref.read(historyProvider.notifier).clear(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              riwayat.when(
                loading: () => const Padding(
                  padding: EdgeInsets.all(12),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (Object e, StackTrace s) => Text(
                  'Riwayat tidak dapat dimuat: $e',
                  style: AppText.caption,
                ),
                data: (List<HistoryEntry> items) {
                  if (items.isEmpty) {
                    return Text('Belum ada riwayat.', style: AppText.body);
                  }
                  return Column(
                    children: <Widget>[
                      for (final HistoryEntry item in items)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            '${item.penyakit} — kedekatan '
                            '${item.kedekatan.toStringAsFixed(2)} · inferensi '
                            '${item.inferensi.toStringAsFixed(2)}',
                            style: AppText.body,
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Sistem ini tidak menggantikan dokter.',
          style: AppText.caption,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
