import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/trait_content.dart';
import '../logic/format.dart';
import '../logic/scoring.dart';
import '../theme.dart';
import '../widgets/radar_chart.dart';
import '../widgets/trait_bar.dart';
import 'history_screen.dart';
import 'quiz_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.result,
    this.justSaved = false,
  });

  final AssessmentResult result;
  final bool justSaved;

  String _plainText() {
    final StringBuffer buffer = StringBuffer()
      ..writeln('بوصلة الشخصية — ${formatShortDate(result.date)}')
      ..writeln();
    for (final TraitScore score in result.ranked) {
      final TraitLevelText? level =
          kTraitContent[score.trait]?.forPercent(score.percent);
      buffer.writeln(
        '${score.trait.arabicName}: ${score.percent}% (${level?.label ?? ''})',
      );
    }
    buffer
      ..writeln()
      ..writeln(result.summary);
    return buffer.toString();
  }

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: _plainText()));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نسخ النتيجة')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<TraitScore> ranked = result.ranked;

    return Scaffold(
      appBar: AppBar(title: const Text('نتيجتك')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
          children: <Widget>[
            if (justSaved)
              Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  color: AppColors.brandFaint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: <Widget>[
                    Icon(Icons.check_circle_outline,
                        size: 18, color: AppColors.brand),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'تم حفظ النتيجة على جهازك',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.brand,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Text(
              formatArabicDate(result.date),
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.inkSoft,
              ),
            ),
            const SizedBox(height: 10),
            SoftCard(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Center(
                child: RadarChart(scores: result.scores, dimension: 290),
              ),
            ),
            const SizedBox(height: 14),
            SoftCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    'الملخص',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    result.summary,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SoftCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    'الدرجات',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 6),
                  for (final TraitScore score in result.scores)
                    TraitBar(score: score),
                ],
              ),
            ),
            const SizedBox(height: 14),
            for (int i = 0; i < ranked.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _TraitCard(
                  score: ranked[i],
                  initiallyOpen: i == 0,
                ),
              ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.paper,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.line),
              ),
              child: Text(
                'ملاحظة: البُعد الخامس في النموذج العلمي هو العصابية، '
                'ونعرضه هنا معكوسًا باسم «الاستقرار الانفعالي» ليكون '
                'التفسير إيجابيًا وأسهل قراءة. الدرجة الأعلى تعني استقرارًا أكبر.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: <Widget>[
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: AppColors.brand),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    onPressed: () => _copy(context),
                    icon: const Icon(Icons.copy_all_outlined,
                        size: 18, color: AppColors.brand),
                    label: const Text(
                      'نسخ النتيجة',
                      style: TextStyle(
                        color: AppColors.brand,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.brand,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => const QuizScreen(),
                        ),
                      );
                    },
                    child: const Text('إعادة الاختبار'),
                  ),
                ),
              ],
            ),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const HistoryScreen(),
                    ),
                  );
                },
                child: const Text(
                  'كل نتائجي',
                  style: TextStyle(
                    color: AppColors.brand,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TraitCard extends StatefulWidget {
  const _TraitCard({required this.score, required this.initiallyOpen});

  final TraitScore score;
  final bool initiallyOpen;

  @override
  State<_TraitCard> createState() => _TraitCardState();
}

class _TraitCardState extends State<_TraitCard> {
  late bool _open = widget.initiallyOpen;

  @override
  Widget build(BuildContext context) {
    final Trait trait = widget.score.trait;
    final TraitContent? content = kTraitContent[trait];
    final TraitLevelText? level = content?.forPercent(widget.score.percent);

    return SoftCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          InkWell(
            onTap: () => setState(() => _open = !_open),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        trait.arabicName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        trait.hint,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.brandFaint,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${widget.score.percent}% · ${level?.label ?? ''}',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.brand,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  _open ? Icons.expand_less : Icons.expand_more,
                  color: AppColors.inkSoft,
                ),
              ],
            ),
          ),
          if (_open && level != null) ...<Widget>[
            const SizedBox(height: 12),
            Text(level.body, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 12),
            _MiniBlock(
              icon: Icons.auto_awesome_outlined,
              title: 'نقاط القوة',
              text: level.strengths,
            ),
            const SizedBox(height: 8),
            _MiniBlock(
              icon: Icons.tips_and_updates_outlined,
              title: 'توصية عملية',
              text: level.tip,
            ),
          ],
        ],
      ),
    );
  }
}

class _MiniBlock extends StatelessWidget {
  const _MiniBlock({
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.sand,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 17, color: AppColors.brand),
          const SizedBox(width: 9),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.7,
                  color: AppColors.inkSoft,
                ),
                children: <TextSpan>[
                  TextSpan(
                    text: '$title: ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  TextSpan(text: text),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
