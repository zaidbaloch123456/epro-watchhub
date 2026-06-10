import 'package:flutter/material.dart';
import '../models/watch_model.dart';
import '../models/review_model.dart';
import '../utils/mock_data.dart';

class ShopProvider with ChangeNotifier {
  final List<Watch> _watches = List.from(MockData.watches);
  final List<Watch> _cart = [];
  final List<String> _wishlistIds = [];
  final List<Review> _reviews = [];

  List<Watch> get watches => _watches;
  List<Watch> get cart => _cart;
  List<String> get wishlistIds => _wishlistIds;

  ShopProvider() {
    _initializeReviews();
  }

  double get totalAmount {
    double total = 0;
    for (var item in _cart) {
      total += item.price;
    }
    return total;
  }

  void _initializeReviews() {
    _reviews.addAll([
      Review(
        id: 'r1',
        watchId: '1',
        userName: 'James Smith',
        rating: 5.0,
        comment: 'Absolute masterpiece. The build quality is unmatched and the classic design goes with everything.',
        date: DateTime.now().subtract(const Duration(days: 8)),
        helpfulnessCount: 15,
      ),
      Review(
        id: 'r2',
        watchId: '1',
        userName: 'Sophia Davis',
        rating: 4.0,
        comment: "Beautiful timepiece. Only complaint is the weight, it's slightly heavier than expected but feels premium.",
        date: DateTime.now().subtract(const Duration(days: 3)),
        helpfulnessCount: 8,
      ),
      Review(
        id: 'r3',
        watchId: '1',
        userName: 'Michael Brown',
        rating: 5.0,
        comment: 'Got this for my anniversary. The bezel is stunning and the movement is extremely precise.',
        date: DateTime.now().subtract(const Duration(days: 28)),
        helpfulnessCount: 32,
      ),
      Review(
        id: 'r4',
        watchId: '2',
        userName: 'Oliver Wilson',
        rating: 5.0,
        comment: 'An iconic piece of history on the wrist. Highly recommend the manual wind model.',
        date: DateTime.now().subtract(const Duration(days: 17)),
        helpfulnessCount: 22,
      ),
      Review(
        id: 'r5',
        watchId: '2',
        userName: 'Emma Taylor',
        rating: 4.0,
        comment: 'Stunning watch. The history alone makes it worth it. Fits perfectly on a 6.5 inch wrist.',
        date: DateTime.now().subtract(const Duration(days: 2)),
        helpfulnessCount: 5,
      ),
      Review(
        id: 'r6',
        watchId: '3',
        userName: 'William Jones',
        rating: 5.0,
        comment: 'The octagon bezel is legendary. Catches the light like no other watch.',
        date: DateTime.now().subtract(const Duration(days: 13)),
        helpfulnessCount: 41,
      ),
      Review(
        id: 'r7',
        watchId: '3',
        userName: 'Lucas Martinez',
        rating: 5.0,
        comment: 'Exquisite craftsmanship. The tapisserie dial is absolute art.',
        date: DateTime.now().subtract(const Duration(days: 6)),
        helpfulnessCount: 19,
      ),
    ]);
    
    // Recalculate watch ratings based on initial reviews to be dynamically accurate!
    _recalculateAllWatchRatings();
  }

  void _recalculateAllWatchRatings() {
    for (int i = 0; i < _watches.length; i++) {
      final watchId = _watches[i].id;
      final watchReviews = _reviews.where((r) => r.watchId == watchId).toList();
      if (watchReviews.isNotEmpty) {
        final totalRating = watchReviews.fold<double>(0, (sum, r) => sum + r.rating);
        final avgRating = double.parse((totalRating / watchReviews.length).toStringAsFixed(1));
        _watches[i] = _watches[i].copyWith(
          rating: avgRating,
          reviewCount: watchReviews.length,
        );
        
        // Also update MockData so screens referencing it see the correct initial ratings
        final mockIndex = MockData.watches.indexWhere((w) => w.id == watchId);
        if (mockIndex != -1) {
          MockData.watches[mockIndex] = MockData.watches[mockIndex].copyWith(
            rating: avgRating,
            reviewCount: watchReviews.length,
          );
        }
      }
    }
  }

  List<Review> getReviewsForWatch(String watchId) {
    return _reviews.where((r) => r.watchId == watchId).toList();
  }

  void addReview(String watchId, String userName, double rating, String comment) {
    final newReview = Review(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      watchId: watchId,
      userName: userName.isNotEmpty ? userName : 'Anonymous',
      rating: rating,
      comment: comment,
      date: DateTime.now(),
      helpfulnessCount: 0,
    );
    _reviews.add(newReview);

    // Recalculate watch rating & count
    final index = _watches.indexWhere((w) => w.id == watchId);
    if (index != -1) {
      final watchReviews = _reviews.where((r) => r.watchId == watchId).toList();
      final totalRating = watchReviews.fold<double>(0, (sum, r) => sum + r.rating);
      final avgRating = double.parse((totalRating / watchReviews.length).toStringAsFixed(1));
      
      _watches[index] = _watches[index].copyWith(
        rating: avgRating,
        reviewCount: watchReviews.length,
      );
      
      // Also update static MockData so screens directly referencing it see the update!
      final mockIndex = MockData.watches.indexWhere((w) => w.id == watchId);
      if (mockIndex != -1) {
        MockData.watches[mockIndex] = MockData.watches[mockIndex].copyWith(
          rating: avgRating,
          reviewCount: watchReviews.length,
        );
      }
    }
    notifyListeners();
  }

  void incrementHelpfulness(String reviewId) {
    final index = _reviews.indexWhere((r) => r.id == reviewId);
    if (index != -1) {
      _reviews[index] = _reviews[index].copyWith(
        helpfulnessCount: _reviews[index].helpfulnessCount + 1,
      );
      notifyListeners();
    }
  }

  void addToCart(Watch watch) {
    _cart.add(watch);
    notifyListeners();
  }

  void removeFromCart(Watch watch) {
    _cart.remove(watch);
    notifyListeners();
  }

  void toggleWishlist(String watchId) {
    if (_wishlistIds.contains(watchId)) {
      _wishlistIds.remove(watchId);
    } else {
      _wishlistIds.add(watchId);
    }
    notifyListeners();
  }

  bool isInWishlist(String watchId) {
    return _wishlistIds.contains(watchId);
  }
}
