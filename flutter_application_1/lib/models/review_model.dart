class Review {
  final String id;
  final String watchId;
  final String userName;
  final double rating; // 1.0 to 5.0
  final String comment;
  final DateTime date;
  int helpfulnessCount;

  Review({
    required this.id,
    required this.watchId,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
    this.helpfulnessCount = 0,
  });

  Review copyWith({
    String? id,
    String? watchId,
    String? userName,
    double? rating,
    String? comment,
    DateTime? date,
    int? helpfulnessCount,
  }) {
    return Review(
      id: id ?? this.id,
      watchId: watchId ?? this.watchId,
      userName: userName ?? this.userName,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      date: date ?? this.date,
      helpfulnessCount: helpfulnessCount ?? this.helpfulnessCount,
    );
  }
}
