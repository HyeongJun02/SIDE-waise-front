// lib/services/api_client.dart (Mock)
import 'dart:async';
import '../models/quote.dart';

class ApiClient {
  Future<Quote> fetchTodayQuote() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const Quote(
      id: '2025-09-08',
      template: '(A)를 예측하는 최선의 방법은\n(B)를 창조하는 것이다.',
      author: '앨런 케이',
      answerA: '미래',
      answerB: '미래',
    );
  }

  Future<void> submitFill(Submission s) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // TODO: 네트워크 전송
  }

  Future<List<Submission>> fetchRanking(String quoteId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      const Submission(
        userId: 'best',
        quoteId: '2025-09-08',
        fillA: '우하하를',
        fillB: '우하하를',
        likes: 32486,
      ),
      const Submission(
        userId: 'u1',
        quoteId: '2025-09-08',
        fillA: '○○',
        fillB: '□□',
        likes: 12,
      ),
      const Submission(
        userId: 'u2',
        quoteId: '2025-09-08',
        fillA: '○○',
        fillB: '□□',
        likes: 4,
      ),
    ];
  }
}
