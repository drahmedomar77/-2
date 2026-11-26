/// الأبعاد الخمسة الكبرى في نموذج الشخصية (Big Five / OCEAN).
///
/// ملاحظة علمية: البُعد الخامس في النموذج هو العصابية (Neuroticism)،
/// ونعرضه هنا معكوسًا باسم «الاستقرار الانفعالي» لأن صياغته الإيجابية
/// أسهل على القارئ، مع توضيح ذلك في شاشة النتيجة.
enum Trait {
  openness,
  conscientiousness,
  extraversion,
  agreeableness,
  stability,
}

extension TraitX on Trait {
  String get arabicName {
    switch (this) {
      case Trait.openness:
        return 'الانفتاح';
      case Trait.conscientiousness:
        return 'الانتظام';
      case Trait.extraversion:
        return 'الانبساطية';
      case Trait.agreeableness:
        return 'التوافق';
      case Trait.stability:
        return 'الاستقرار الانفعالي';
    }
  }

  String get letter {
    switch (this) {
      case Trait.openness:
        return 'O';
      case Trait.conscientiousness:
        return 'C';
      case Trait.extraversion:
        return 'E';
      case Trait.agreeableness:
        return 'A';
      case Trait.stability:
        return 'S';
    }
  }

  String get hint {
    switch (this) {
      case Trait.openness:
        return 'التجربة، الخيال، تقبّل الجديد';
      case Trait.conscientiousness:
        return 'التنظيم، الالتزام، إتمام المهام';
      case Trait.extraversion:
        return 'الطاقة الاجتماعية، المبادرة، الحيوية';
      case Trait.agreeableness:
        return 'التعاون، التفهّم، حفظ العلاقات';
      case Trait.stability:
        return 'الهدوء تحت الضغط، الاتزان الانفعالي';
    }
  }
}

/// عبارة واحدة في الاختبار.
class QuizItem {
  const QuizItem(this.text, this.trait, {this.reversed = false});

  final String text;
  final Trait trait;

  /// البنود المعكوسة تُحسب بالمقلوب (6 − الدرجة).
  final bool reversed;
}
