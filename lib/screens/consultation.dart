import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sp_ispa/widgets/blur_background.dart';
import 'package:sp_ispa/widgets/bottom_nav.dart';
import 'package:sp_ispa/widgets/consultation_form.dart';
import 'package:sp_ispa/widgets/glass_app_bar.dart';

class ConsultationScreen extends StatelessWidget {
  const ConsultationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const GlassAppBar(title: 'Konsultasi Gejala', showBack: true),
      body: BlurBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConsultationForm(
            showProgress: true,
            onProcessed: () => context.go('/hasil'),
          ),
        ),
      ),
      bottomNavigationBar: const BottomNav(index: 1),
    );
  }
}
