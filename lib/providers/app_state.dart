// lib/providers/app_state.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/quote.dart';
import '../services/api_client.dart';

final apiProvider = Provider<ApiClient>((ref) => ApiClient());

class TodayState {
  final Quote? quote;
  final String? fillA;
  final String? fillB;
  final bool submitted; // 오늘 제출/건너뛰기 여부
  const TodayState({
    this.quote,
    this.fillA,
    this.fillB,
    this.submitted = false,
  });

  TodayState copyWith({
    Quote? quote,
    String? fillA,
    String? fillB,
    bool? submitted,
  }) => TodayState(
    quote: quote ?? this.quote,
    fillA: fillA ?? this.fillA,
    fillB: fillB ?? this.fillB,
    submitted: submitted ?? this.submitted,
  );
}

class TodayNotifier extends StateNotifier<TodayState> {
  TodayNotifier(this._api) : super(const TodayState());
  final ApiClient _api;

  Future<void> load() async {
    final q = await _api.fetchTodayQuote();
    state = state.copyWith(quote: q);
  }

  void setFill({String? a, String? b}) {
    state = state.copyWith(fillA: a ?? state.fillA, fillB: b ?? state.fillB);
  }

  Future<void> skipToday() async {
    state = state.copyWith(submitted: true);
  }

  Future<void> submit() async {
    final q = state.quote;
    if (q == null) return;
    await _api.submitFill(
      Submission(
        userId: 'me',
        quoteId: q.id,
        fillA: state.fillA ?? '',
        fillB: state.fillB ?? '',
      ),
    );
    state = state.copyWith(submitted: true);
  }
}

final todayProvider = StateNotifierProvider<TodayNotifier, TodayState>((ref) {
  return TodayNotifier(ref.read(apiProvider));
});
