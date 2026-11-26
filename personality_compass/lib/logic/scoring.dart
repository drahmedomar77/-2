import '../data/questions.dart';
import '../data/trait_content.dart';
import '../models/quiz_item.dart';

export '../models/quiz_item.dart';

class TraitScore {
  const TraitScore(this.trait, this.percent);

  final Trait trait;
  final int percent;
}

/// نتيجة تحليل كاملة: نسبة مئوية لكل بُعد من 0 إلى 100.
class AssessmentResult {
  AssessmentResult({required this.date, required this.percents});

  final DateTime date;
  final Map<Trait, int> percents;

  List<TraitScore> get scores {
    return Trait.values
        .map((Trait t) => TraitScore(t, percents[t] ?? 0))
        .toList(growable: false);
  }

  List<TraitScore> get ranked {
    final List<TraitScore> list = scores.toList();
    list.sort((TraitScore a, TraitScore b) => b.percent.compareTo(a.percent));
    return list;
  }

  TraitScore get strongest => ranked.first;
  TraitScore get weakest => ranked.last;

  /// ملخص من ثلاث جمل مبني على أعلى بُعد وأدنى بُعد.
  String get summary {
    final TraitScore top = strongest;
    final TraitScore bottom = weakest;
    final String topTag = kTraitContent[top.trait]?.tagline ?? '';
    return 'أبرز ما يميزك هو ${top.trait.arabicName} بنسبة ${top.percent}%، '
        'وهو البُعد الذي يشرح $topTag. '
        'وفي المقابل يأتي ${bottom.trait.arabicName} في أدنى درجاتك '
        '(${bottom.percent}%)، وهنا تظهر المساحة الأكبر للنمو. '
        'هذان البُعدان معًا يرسمان أسلوبك: كيف تبدأ، وكيف تحافظ على استمرارك.';
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'date': date.toIso8601String(),
      'percents': percents.map(
        (Trait key, int value) => MapEntry<String, int>(key.name, value),
      ),
    };
  }

  static AssessmentResult fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> raw =
        (json['percents'] as Map<dynamic, dynamic>? ?? <dynamic, dynamic>{})
            .cast<String, dynamic>();
    final Map<Trait, int> parsed = <Trait, int>{};
    for (final Trait t in Trait.values) {
      final Object? value = raw[t.name];
      if (value is int) parsed[t] = value;
    }
    return AssessmentResult(
      date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
      percents: parsed,
    );
  }
}

/// يحوّل إجابات المستخدم (1..5 لكل عبارة) إلى نتيجة.
/// البنود المعكوسة تُقلب قبل الجمع، ثم تُطبَّع الدرجة من 6..30 إلى 0..100.
AssessmentResult scoreAnswers(List<int> answers) {
  final Map<Trait, int> sums = <Trait, int>{};
  for (final Trait t in Trait.values) {
    sums[t] = 0;
  }

  for (int i = 0; i < kQuestions.length && i < answers.length; i++) {
    final QuizItem item = kQuestions[i];
    final int value = answers[i].clamp(1, 5);
    final int effective = item.reversed ? 6 - value : value;
    sums[item.trait] = (sums[item.trait] ?? 0) + effective;
  }

  final Map<Trait, int> percents = <Trait, int>{};
  sums.forEach((Trait trait, int sum) {
    final double normalized = (sum - 6) / 24 * 100;
    percents[trait] = normalized.round().clamp(0, 100);
  });

  return AssessmentResult(date: DateTime.now(), percents: percents);
}
