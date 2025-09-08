// lib/pages/ranking_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_state.dart';
import '../models/quote.dart';

class RankingPage extends ConsumerWidget {
  const RankingPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final api = ref.read(apiProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('홈으로')),
      body: SafeArea(
        child: FutureBuilder<List<Submission>>(
          future: api.fetchRanking(today.quote?.id ?? ''),
          builder: (context, snap) {
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final list = snap.data!;
            final best = list.isNotEmpty ? list.first : null;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '오늘의 정답',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      today.quote == null
                          ? ''
                          : today.quote!.template
                                .replaceAll('(A)', today.quote!.answerA)
                                .replaceAll('(B)', today.quote!.answerB)
                                .trim(),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (best != null) ...[
                    _BestTile(best: best),
                    const SizedBox(height: 16),
                  ],
                  const _RecentHeader(),
                  for (final s in list.skip(1)) _SubmissionTile(s: s),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BestTile extends StatelessWidget {
  const _BestTile({required this.best});
  final Submission best;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber),
        color: Colors.amber.withOpacity(0.06),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Best',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: _SubmissionBody(s: best)),
        ],
      ),
    );
  }
}

class _RecentHeader extends StatelessWidget {
  const _RecentHeader();
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text('최신순', style: Theme.of(context).textTheme.labelLarge)],
    );
  }
}

class _SubmissionTile extends StatelessWidget {
  const _SubmissionTile({required this.s});
  final Submission s;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
      ),
      child: _SubmissionBody(s: s),
    );
  }
}

class _SubmissionBody extends StatelessWidget {
  const _SubmissionBody({required this.s});
  final Submission s;
  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${s.fillA}를 예측하는 최선의 방법은\n${s.fillB}를 창조하는 것이다.',
          style: tt.bodyLarge,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.thumb_up_alt_outlined, size: 16),
            const SizedBox(width: 4),
            Text('${s.likes}'),
            const SizedBox(width: 12),
            const Icon(Icons.notifications_active_outlined, size: 16),
          ],
        ),
      ],
    );
  }
}
