import 'package:flutter/material.dart';

import '../data/questions.dart';
import '../logic/scoring.dart';
import '../logic/storage.dart';
import '../theme.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final PageController _controller = PageController();
  final List<int> _answers = List<int>.filled(kQuestions.length, 0);
  int _index = 0;
  bool _locked = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _select(int value) {
    if (_locked) return;
    setState(() {
      _answers[_index] = value;
      _locked = true;
    });

    Future<void>.delayed(const Duration(milliseconds: 190), () {
      if (!mounted) return;
      if (_index < kQuestions.length - 1) {
        _controller.nextPage(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
        );
        setState(() {
          _index += 1;
          _locked = false;
        });
      } else {
        _finish();
      }
    });
  }

  Future<void> _finish() async {
    final AssessmentResult result = scoreAnswers(_answers);
    await saveResult(result);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => ResultScreen(result: result, justSaved: true),
      ),
    );
  }

  void _back() {
    if (_index == 0) {
      Navigator.of(context).pop();
      return;
    }
    _controller.previousPage(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
    setState(() {
      _index -= 1;
      _locked = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double progress = (_index + 1) / kQuestions.length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_forward),
          onPressed: _back,
        ),
        title: Text('${_index + 1} من ${kQuestions.length}'),
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  backgroundColor: AppColors.inkFaint,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.brandLight,
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: kQuestions.length,
                itemBuilder: (BuildContext context, int i) {
                  return _QuestionPage(
                    item: kQuestions[i],
                    selected: _answers[i],
                    onSelect: i == _index ? _select : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuestionPage extends StatelessWidget {
  const _QuestionPage({
    required this.item,
    required this.selected,
    required this.onSelect,
  });

  final QuizItem item;
  final int selected;
  final void Function(int)? onSelect;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 26, 22, 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            item.text,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'إلى أي مدى تنطبق عليك هذه العبارة؟',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 22),
          for (int v = 1; v <= 5; v++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _OptionRow(
                label: kScaleLabels[v - 1],
                value: v,
                isSelected: selected == v,
                onTap: onSelect == null ? null : () => onSelect!(v),
              ),
            ),
        ],
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.label,
    required this.value,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int value;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.brandSoft : AppColors.paper,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.brand : AppColors.line,
            width: isSelected ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 26,
              height: 26,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.brand : AppColors.inkFaint,
              ),
              child: Text(
                '$value',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: isSelected ? AppColors.paper : AppColors.inkSoft,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? AppColors.brand : AppColors.ink,
                ),
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, size: 20, color: AppColors.brand),
          ],
        ),
      ),
    );
  }
}
