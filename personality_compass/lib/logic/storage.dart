import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'scoring.dart';

const String _storageKey = 'bawsala_results_v1';

/// كل النتائج محفوظة على الجهاز فقط، بلا حساب وبلا خادم.
Future<List<AssessmentResult>> loadResults() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final List<String> raw = prefs.getStringList(_storageKey) ?? <String>[];
  final List<AssessmentResult> results = <AssessmentResult>[];

  for (final String entry in raw) {
    try {
      final Object? decoded = jsonDecode(entry);
      if (decoded is Map<String, dynamic>) {
        results.add(AssessmentResult.fromJson(decoded));
      }
    } on FormatException {
      // سجل تالف أو من إصدار أقدم: نتجاهله بدل إسقاط بقية السجل.
      continue;
    }
  }

  results.sort(
    (AssessmentResult a, AssessmentResult b) => b.date.compareTo(a.date),
  );
  return results;
}

Future<void> saveResult(AssessmentResult result) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final List<String> raw = prefs.getStringList(_storageKey) ?? <String>[];
  raw.add(jsonEncode(result.toJson()));
  await prefs.setStringList(_storageKey, raw);
}

Future<void> clearResults() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.remove(_storageKey);
}
