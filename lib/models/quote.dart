// lib/models/quote.dart
class Quote {
  final String id;
  final String template; // e.g. "(A)를 예측하는 최선의 방법은 (B)를 창조하는 것이다. - 앨런 케이 -"
  final String author;
  final String answerA;
  final String answerB;

  const Quote({
    required this.id,
    required this.template,
    required this.author,
    required this.answerA,
    required this.answerB,
  });
}

class Submission {
  final String userId;
  final String quoteId;
  final String fillA;
  final String fillB;
  final int likes;
  const Submission({
    required this.userId,
    required this.quoteId,
    required this.fillA,
    required this.fillB,
    this.likes = 0,
  });
}
