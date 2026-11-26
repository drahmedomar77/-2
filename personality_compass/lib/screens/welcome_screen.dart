import 'package:flutter/material.dart';

import '../theme.dart';
import 'history_screen.dart';
import 'quiz_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 26, 22, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.brandFaint,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  'نموذج العوامل الخمسة الكبرى',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brand,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'بوصلة الشخصية',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 10),
              Text(
                'ثلاثون عبارة قصيرة، وخمس دقائق، ثم تقرير يوضح موقعك على '
                'خمسة أبعاد أساسية في علم نفس الشخصية.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 22),
              const SoftCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'كيف يعمل',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    SizedBox(height: 12),
                    _StepRow(
                      number: '1',
                      text: 'تجيب على $kQuestionsCountLabel عبارة بمقياس من '
                          '«لا ينطبق إطلاقًا» إلى «ينطبق تمامًا».',
                    ),
                    SizedBox(height: 10),
                    _StepRow(
                      number: '2',
                      text: 'تُحسب درجتك في كل بُعد، وتُحوَّل إلى نسبة من 0 إلى 100.',
                    ),
                    SizedBox(height: 10),
                    _StepRow(
                      number: '3',
                      text: 'تحصل على مخطط وقراءة تفصيلية لكل بُعد مع توصية عملية.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SoftCard(
                color: const Color(0xFFFFF7EC),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Icon(
                      Icons.info_outline,
                      size: 19,
                      color: AppColors.amber,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'هذه النتيجة أداة للتعرّف على النفس والتطوير الشخصي، '
                        'وليست تشخيصًا نفسيًا أو تقييمًا سريريًا. لا تُستخدم '
                        'لقرارات التوظيف أو التشخيص الطبي.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.brand,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const QuizScreen(),
                      ),
                    );
                  },
                  child: const Text('ابدأ التحليل'),
                ),
              ),
              const SizedBox(height: 8),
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
                    'نتائجي السابقة',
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
      ),
    );
  }
}

/// عدد العبارات مكتوب كنص ثابت في الواجهة لتجنّب بناء جملة معقّدة داخل const.
const String kQuestionsCountLabel = '30';

class _StepRow extends StatelessWidget {
  const _StepRow({required this.number, required this.text});

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.brandSoft,
            shape: BoxShape.circle,
          ),
          child: Text(
            number,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: AppColors.brand,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }
}
