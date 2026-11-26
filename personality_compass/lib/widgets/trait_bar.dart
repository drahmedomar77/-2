import 'package:flutter/material.dart';

import '../logic/scoring.dart';
import '../theme.dart';

/// شريط نسبة لبُعد واحد.
class TraitBar extends StatelessWidget {
  const TraitBar({super.key, required this.score});

  final TraitScore score;

  @override
  Widget build(BuildContext context) {
    final double factor = (score.percent.clamp(0, 100)) / 100;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  score.trait.arabicName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ),
              Text(
                '${score.percent}%',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.brand,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Container(
              height: 9,
              color: AppColors.inkFaint,
              child: FractionallySizedBox(
                alignment: Alignment.centerRight,
                widthFactor: factor,
                child: Container(color: AppColors.brandLight),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
