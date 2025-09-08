// lib/pages/today_quote_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_state.dart';
import '../widgets/quote_card.dart';

class TodayQuotePage extends ConsumerStatefulWidget {
  const TodayQuotePage({super.key});
  @override
  ConsumerState<TodayQuotePage> createState() => _TodayQuotePageState();
}

class _TodayQuotePageState extends ConsumerState<TodayQuotePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(todayProvider.notifier).load());
  }

  Future<void> _editField({required String label, required bool isA}) async {
    final controller = TextEditingController(
      text: isA ? ref.read(todayProvider).fillA : ref.read(todayProvider).fillB,
    );
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$label 입력'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 24,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('확인'),
          ),
        ],
      ),
    );
    if (result != null) {
      ref
          .read(todayProvider.notifier)
          .setFill(a: isA ? result : null, b: isA ? null : result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(todayProvider);
    final notifier = ref.read(todayProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('뒤로가기'),
        leading: BackButton(onPressed: () => Navigator.pop(context)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (state.quote == null)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: CircularProgressIndicator(),
                  ),
                )
              else ...[
                QuoteCard(
                  text: state.quote!.template,
                  onTapA: state.submitted
                      ? () {}
                      : () => _editField(label: 'A', isA: true),
                  onTapB: state.submitted
                      ? () {}
                      : () => _editField(label: 'B', isA: false),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '- ${state.quote!.author} -',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(height: 24),
                _Preview(state: state),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: _BottomBar(
        submitted: state.submitted,
        onSkip: () async {
          if (state.submitted) return;
          final ok = await _confirm(context, '건너뛰시겠습니까?', '다시 제출할 수 없습니다.');
          if (ok) await notifier.skipToday();
        },
        onSubmit: () async {
          if (state.submitted) return;
          final ok = await _confirm(context, '제출하시겠습니까?', '제출은 수정할 수 없습니다.');
          if (ok) await notifier.submit();
        },
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.state});
  final TodayState state;
  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('미리보기', style: tt.titleMedium),
          const SizedBox(height: 12),
          Text(
            state.quote == null
                ? ''
                : (state.quote!.template
                      .replaceAll('(A)', (state.fillA ?? '(A)'))
                      .replaceAll('(B)', (state.fillB ?? '(B)'))),
            style: tt.bodyLarge,
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.submitted,
    required this.onSkip,
    required this.onSubmit,
  });
  final bool submitted;
  final VoidCallback onSkip;
  final VoidCallback onSubmit;
  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.paddingOf(context).bottom;
    return SafeArea(
      top: false,
      child: Container(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + pad),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: submitted ? null : onSkip,
                child: const Text('건너뛰기'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: submitted ? null : onSubmit,
                child: const Text('제출하기'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<bool> _confirm(BuildContext context, String title, String body) async {
  final res = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('아니오'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('네'),
        ),
      ],
    ),
  );
  return res ?? false;
}
