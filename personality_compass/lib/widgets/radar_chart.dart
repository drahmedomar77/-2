import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../logic/scoring.dart';
import '../theme.dart';

/// مخطط رادار خماسي مرسوم يدويًا، بلا حزم خارجية.
class RadarChart extends StatelessWidget {
  const RadarChart({super.key, required this.scores, this.dimension = 300});

  final List<TraitScore> scores;
  final double dimension;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: dimension,
      height: dimension,
      child: CustomPaint(
        painter: _RadarPainter(scores: scores),
        size: Size(dimension, dimension),
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  _RadarPainter({required this.scores});

  final List<TraitScore> scores;

  @override
  void paint(Canvas canvas, Size size) {
    if (scores.isEmpty) return;

    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = math.min(size.width, size.height) / 2 - 44;
    final int count = scores.length;
    const double startAngle = -math.pi / 2;

    Offset pointAt(int index, double r) {
      final double angle = startAngle + (2 * math.pi * index) / count;
      return Offset(
        center.dx + r * math.cos(angle),
        center.dy + r * math.sin(angle),
      );
    }

    // شبكة خلفية.
    final Paint gridPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = AppColors.line;

    for (int ring = 1; ring <= 4; ring++) {
      final double r = radius * ring / 4;
      final Path path = Path();
      for (int i = 0; i < count; i++) {
        final Offset p = pointAt(i, r);
        if (i == 0) {
          path.moveTo(p.dx, p.dy);
        } else {
          path.lineTo(p.dx, p.dy);
        }
      }
      path.close();
      canvas.drawPath(path, gridPaint);
    }

    // المحاور.
    for (int i = 0; i < count; i++) {
      canvas.drawLine(center, pointAt(i, radius), gridPaint);
    }

    // مضلّع النتيجة.
    final Path dataPath = Path();
    for (int i = 0; i < count; i++) {
      final double value = scores[i].percent.clamp(0, 100) / 100;
      final Offset p = pointAt(i, radius * value);
      if (i == 0) {
        dataPath.moveTo(p.dx, p.dy);
      } else {
        dataPath.lineTo(p.dx, p.dy);
      }
    }
    dataPath.close();

    canvas.drawPath(
      dataPath,
      Paint()..color = AppColors.brandSoft,
    );
    canvas.drawPath(
      dataPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = AppColors.brand,
    );

    // نقاط الرؤوس.
    for (int i = 0; i < count; i++) {
      final double value = scores[i].percent.clamp(0, 100) / 100;
      canvas.drawCircle(
        pointAt(i, radius * value),
        3.5,
        Paint()..color = AppColors.brand,
      );
    }

    // التسميات.
    for (int i = 0; i < count; i++) {
      final Offset anchor = pointAt(i, radius + 22);
      final TextPainter tp = TextPainter(
        text: TextSpan(
          text: scores[i].trait.arabicName,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
            height: 1.3,
          ),
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
      )..layout(maxWidth: 96);

      tp.paint(
        canvas,
        Offset(anchor.dx - tp.width / 2, anchor.dy - tp.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) {
    if (oldDelegate.scores.length != scores.length) return true;
    for (int i = 0; i < scores.length; i++) {
      if (oldDelegate.scores[i].percent != scores[i].percent) return true;
    }
    return false;
  }
}
