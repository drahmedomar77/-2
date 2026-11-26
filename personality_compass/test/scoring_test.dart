import 'package:bawsala/data/questions.dart';
import 'package:bawsala/logic/scoring.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('عدد العبارات ست لكل بُعد', () {
    expect(kQuestions.length, 30);
    for (final Trait trait in Trait.values) {
      final int count =
          kQuestions.where((QuizItem q) => q.trait == trait).length;
      expect(count, 6, reason: 'عدد عبارات ${trait.name}');
    }
  });

  test('كل بُعد فيه ثلاث عبارات معكوسة وثلاث مباشرة', () {
    for (final Trait trait in Trait.values) {
      final List<QuizItem> items =
          kQuestions.where((QuizItem q) => q.trait == trait).toList();
      expect(items.where((QuizItem q) => q.reversed).length, 3);
      expect(items.where((QuizItem q) => !q.reversed).length, 3);
    }
  });

  test('إجابات متطرفة في الاتجاه الإيجابي تعطي 100%', () {
    final List<int> answers = kQuestions
        .map((QuizItem q) => q.reversed ? 1 : 5)
        .toList(growable: false);
    final AssessmentResult result = scoreAnswers(answers);
    for (final TraitScore score in result.scores) {
      expect(score.percent, 100, reason: score.trait.name);
    }
  });

  test('إجابات متطرفة في الاتجاه السلبي تعطي 0%', () {
    final List<int> answers = kQuestions
        .map((QuizItem q) => q.reversed ? 5 : 1)
        .toList(growable: false);
    final AssessmentResult result = scoreAnswers(answers);
    for (final TraitScore score in result.scores) {
      expect(score.percent, 0, reason: score.trait.name);
    }
  });

  test('الإجابة المحايدة (كلها 3) تعطي 50%', () {
    final List<int> answers = List<int>.filled(kQuestions.length, 3);
    final AssessmentResult result = scoreAnswers(answers);
    for (final TraitScore score in result.scores) {
      expect(score.percent, 50, reason: score.trait.name);
    }
  });

  test('الترتيب والملخص يعملان', () {
    final List<int> answers = List<int>.filled(kQuestions.length, 3);
    final AssessmentResult result = scoreAnswers(answers);
    expect(result.ranked.length, 5);
    expect(result.summary.contains('الانفتاح'), isTrue);
    final AssessmentResult restored =
        AssessmentResult.fromJson(result.toJson());
    expect(restored.percents.length, 5);
  });
}
