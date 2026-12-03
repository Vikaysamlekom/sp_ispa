import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sp_ispa/core/constants.dart';
import 'package:sp_ispa/core/theme.dart';
import 'package:sp_ispa/models/diagnosis_result.dart';

/// Grafik batang horizontal nilai kedekatan (0-1).
/// Makin kecil nilai = makin dekat; batang terkecil diberi tanda biru.
class KedekatanBarChart extends StatelessWidget {
  const KedekatanBarChart({
    super.key,
    required this.result,
    this.chartHeight = 264,
  });

  final DiagnosisResult result;
  final double chartHeight;

  @override
  Widget build(BuildContext context) {
    final List<DiseaseScore> urut = result.sorted;
    final String idTerdekat = result.palingDekat.disease.id;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (DemoFlags.contohData)
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.glass,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(color: AppColors.glassBorder),
              ),
              child: Text('Contoh data', style: AppText.caption),
            ),
          ),
        const SizedBox(height: 8),
        Text(
          'Semakin kecil nilai, semakin dekat dengan gejala Anda',
          style: AppText.caption,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: chartHeight,
          child: Center(
            child: RotatedBox(
              quarterTurns: 1,
              child: SizedBox(
                width: chartHeight,
                height: 320,
                child: BarChart(
                  BarChartData(
                    minY: 0,
                    maxY: 1,
                    alignment: BarChartAlignment.spaceBetween,
                    groupsSpace: 10,
                    barGroups: <BarChartGroupData>[
                      for (int i = 0; i < urut.length; i++)
                        BarChartGroupData(
                          x: i,
                          barRods: <BarChartRodData>[
                            BarChartRodData(
                              toY: urut[i].kedekatan,
                              color: urut[i].disease.id == idTerdekat
                                  ? AppColors.accent
                                  : const Color(0xFFB9C7E4),
                              width: 18,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(6),
                                topRight: Radius.circular(6),
                              ),
                            ),
                          ],
                        ),
                    ],
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 0.25,
                          reservedSize: 26,
                          getTitlesWidget: (double value, TitleMeta meta) {
                            if (value < 0 || value > 1) {
                              return const SizedBox.shrink();
                            }
                            return RotatedBox(
                              quarterTurns: -1,
                              child: Text(
                                value.toStringAsFixed(2),
                                style: AppText.caption.copyWith(fontSize: 9),
                              ),
                            );
                          },
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 84,
                          getTitlesWidget: (double value, TitleMeta meta) {
                            final int i = value.toInt();
                            if (i < 0 || i >= urut.length) {
                              return const SizedBox.shrink();
                            }
                            final DiseaseScore s = urut[i];
                            final bool terdekat = s.disease.id == idTerdekat;
                            return RotatedBox(
                              quarterTurns: -1,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  if (terdekat)
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        color: AppColors.accent,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  const SizedBox(height: 3),
                                  Text(
                                    s.disease.name,
                                    style: AppText.caption.copyWith(
                                      color: AppColors.ink,
                                      fontSize: 11,
                                      fontWeight: terdekat
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                    ),
                                  ),
                                  if (terdekat)
                                    Text(
                                      'Paling dekat',
                                      style: AppText.caption.copyWith(
                                        color: AppColors.accent,
                                        fontSize: 9,
                                      ),
                                    ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${s.kedekatan.toStringAsFixed(2)} · inf ${s.inference.toStringAsFixed(2)}',
                                    style: AppText.caption.copyWith(
                                      fontSize: 9,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    barTouchData: const BarTouchData(enabled: false),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
