import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sp_ispa/core/theme.dart';
import 'package:sp_ispa/data/diseases.dart';
import 'package:sp_ispa/widgets/blur_background.dart';
import 'package:sp_ispa/widgets/bottom_nav.dart';
import 'package:sp_ispa/widgets/glass_app_bar.dart';
import 'package:sp_ispa/widgets/glass_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GlassAppBar(
        title: 'SP ISPA',
        actions: <Widget>[
          Tooltip(
            message: 'Tentang SP ISPA',
            child: Semantics(
              button: true,
              label: 'Tentang SP ISPA',
              child: IconButton(
                icon: const Icon(Icons.info_outline, color: AppColors.accent),
                onPressed: () => context.go('/tentang'),
              ),
            ),
          ),
        ],
      ),
      body: BlurBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text('Halo, selamat datang di SP ISPA.', style: AppText.body),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.ink,
                  borderRadius: BorderRadius.circular(AppRadius.cardLarge),
                  boxShadow: AppElevation.glass,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('Cek gejala ISPA lebih awal', style: AppText.onHero),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () => context.go('/konsultasi'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.white,
                          foregroundColor: AppColors.ink,
                          textStyle: AppText.button.copyWith(
                            color: AppColors.ink,
                          ),
                          shape: const StadiumBorder(),
                          elevation: 0,
                        ),
                        child: const Text('Mulai Konsultasi'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text('Penyakit yang dikenali', style: AppText.title),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  for (final Disease d in diseases)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.glass,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        border: Border.all(color: AppColors.glassBorder),
                      ),
                      child: Text(d.name, style: AppText.bodyStrong),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              Text('Cara kerja', style: AppText.title),
              const SizedBox(height: 12),
              GlassCard(
                child: Column(
                  children: <Widget>[
                    for (final MapEntry<int, String> step in const <int, String>{
                      1: 'Isi gejala',
                      2: 'Analisis fuzzy',
                      3: 'Lihat hasil',
                    }.entries)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: <Widget>[
                            Container(
                              width: 32,
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.accent,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '${step.key}',
                                style: AppText.bodyStrong.copyWith(
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(step.value, style: AppText.bodyStrong),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNav(index: 0),
    );
  }
}
