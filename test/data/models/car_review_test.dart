import 'package:flutter_test/flutter_test.dart';

class CarReview {
  final String username;
  final String comment;
  final double rating;

  CarReview({
    required this.username,
    required this.comment,
    required this.rating,
  });

  bool get isPositive => rating >= 4.0;
}

void main() {
  group('CarReview model tests', () {
    test('can create review', () {
      final review = CarReview(
        username: 'Dimash',
        comment: 'Good car',
        rating: 4.5,
      );

      expect(review.username, 'Dimash');
      expect(review.comment, 'Good car');
      expect(review.rating, 4.5);
    });

    test('review is positive when rating is 4 or higher', () {
      final review = CarReview(
        username: 'User',
        comment: 'Nice',
        rating: 4.0,
      );

      expect(review.isPositive, true);
    });
  });
}