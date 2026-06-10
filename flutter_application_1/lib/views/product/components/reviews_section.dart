import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/watch_model.dart';
import '../../../models/review_model.dart';
import '../../../services/shop_provider.dart';
import '../../../utils/constants.dart';

class WatchReviewsSection extends StatefulWidget {
  final Watch watch;

  const WatchReviewsSection({super.key, required this.watch});

  @override
  State<WatchReviewsSection> createState() => _WatchReviewsSectionState();
}

class _WatchReviewsSectionState extends State<WatchReviewsSection> {
  String _sortBy = 'Most Helpful'; // 'Most Helpful', 'Newest First', 'Oldest First'
  String _filterBy = 'All Stars'; // 'All Stars', '5 Stars', '4 Stars', etc.

  // Date formatter helper
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return weeks == 1 ? '1 week ago' : '$weeks weeks ago';
    } else {
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${months[date.month - 1]} ${date.day}, ${date.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final shopProvider = Provider.of<ShopProvider>(context);
    final allReviews = shopProvider.getReviewsForWatch(widget.watch.id);

    // Filter reviews
    List<Review> filteredReviews = List.from(allReviews);
    if (_filterBy != 'All Stars') {
      final starValue = int.parse(_filterBy.split(' ')[0]);
      filteredReviews = filteredReviews.where((r) => r.rating.round() == starValue).toList();
    }

    // Sort reviews
    if (_sortBy == 'Most Helpful') {
      filteredReviews.sort((a, b) => b.helpfulnessCount.compareTo(a.helpfulnessCount));
    } else if (_sortBy == 'Newest First') {
      filteredReviews.sort((a, b) => b.date.compareTo(a.date));
    } else if (_sortBy == 'Oldest First') {
      filteredReviews.sort((a, b) => a.date.compareTo(b.date));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(color: Colors.white10, height: 48),
        const Text(
          'Customer Reviews',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
        const SizedBox(height: 20),

        // Rating Summary Card
        _buildRatingSummaryCard(allReviews),
        const SizedBox(height: 24),

        // Review Filters and Sorting Bar
        _buildControlRow(context, shopProvider, allReviews),
        const SizedBox(height: 20),

        // Reviews List
        if (filteredReviews.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 40.0),
              child: Column(
                children: [
                  const Icon(Icons.rate_review_outlined, color: Colors.white24, size: 60),
                  const SizedBox(height: 16),
                  Text(
                    _filterBy == 'All Stars' 
                      ? 'No reviews yet. Be the first to leave one!'
                      : 'No reviews found with $_filterBy.',
                    style: const TextStyle(color: Colors.white54, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredReviews.length,
            itemBuilder: (context, index) {
              final review = filteredReviews[index];
              return _buildReviewItem(context, shopProvider, review);
            },
          ),
      ],
    );
  }

  Widget _buildRatingSummaryCard(List<Review> reviews) {
    double averageRating = 0.0;
    if (reviews.isNotEmpty) {
      final total = reviews.fold<double>(0, (sum, r) => sum + r.rating);
      averageRating = double.parse((total / reviews.length).toStringAsFixed(1));
    }

    int getStarCount(double star) {
      return reviews.where((r) => r.rating.round() == star).length;
    }

    double getStarPercentage(double star) {
      if (reviews.isEmpty) return 0.0;
      return getStarCount(star) / reviews.length;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppConstants.charcoalGray,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          // Left side overall average
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  reviews.isEmpty ? '0.0' : averageRating.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.primaryGold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return Icon(
                      index < averageRating.round() ? Icons.star : Icons.star_border,
                      color: AppConstants.primaryGold,
                      size: 18,
                    );
                  }),
                ),
                const SizedBox(height: 8),
                Text(
                  '${reviews.length} ${reviews.length == 1 ? "review" : "reviews"}',
                  style: const TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ],
            ),
          ),
          
          // Divider
          Container(
            height: 100,
            width: 1,
            color: Colors.white10,
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),
          
          // Right side star breakdown
          Expanded(
            flex: 3,
            child: Column(
              children: List.generate(5, (index) {
                final starNum = 5.0 - index;
                final pct = getStarPercentage(starNum);
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3.0),
                  child: Row(
                    children: [
                      Text(
                        '${starNum.toInt()}',
                        style: const TextStyle(fontSize: 12, color: Colors.white70, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.star, color: AppConstants.primaryGold, size: 10),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(3),
                          child: LinearProgressIndicator(
                            value: pct,
                            backgroundColor: Colors.white.withOpacity(0.05),
                            valueColor: const AlwaysStoppedAnimation<Color>(AppConstants.primaryGold),
                            minHeight: 6,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 32,
                        child: Text(
                          '${(pct * 100).toInt()}%',
                          textAlign: TextAlign.end,
                          style: const TextStyle(fontSize: 11, color: Colors.white54),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlRow(BuildContext context, ShopProvider provider, List<Review> allReviews) {
    return Row(
      children: [
        // Sort Dropdown
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppConstants.charcoalGray,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white10),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _sortBy,
                dropdownColor: AppConstants.charcoalGray,
                style: const TextStyle(color: Colors.white, fontSize: 13),
                icon: const Icon(Icons.arrow_drop_down, color: AppConstants.primaryGold),
                items: ['Most Helpful', 'Newest First', 'Oldest First'].map((type) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _sortBy = val);
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        
        // Filter Dropdown
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppConstants.charcoalGray,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white10),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _filterBy,
                dropdownColor: AppConstants.charcoalGray,
                style: const TextStyle(color: Colors.white, fontSize: 13),
                icon: const Icon(Icons.arrow_drop_down, color: AppConstants.primaryGold),
                items: ['All Stars', '5 Stars', '4 Stars', '3 Stars', '2 Stars', '1 Star'].map((type) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _filterBy = val);
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),

        // Write Review Button
        OutlinedButton(
          onPressed: () => _showWriteReviewBottomSheet(context, provider),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppConstants.primaryGold),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.edit, color: AppConstants.primaryGold, size: 16),
              SizedBox(width: 4),
              Text(
                'WRITE',
                style: TextStyle(color: AppConstants.primaryGold, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReviewItem(BuildContext context, ShopProvider provider, Review review) {
    // Generate initials for avatar
    final nameParts = review.userName.trim().split(' ');
    final initials = nameParts.length >= 2 
        ? '${nameParts[0][0]}${nameParts[1][0]}'.toUpperCase()
        : nameParts.isNotEmpty && nameParts[0].isNotEmpty ? nameParts[0][0].toUpperCase() : 'A';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppConstants.charcoalGray.withOpacity(0.5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Avatar, Name, Rating, Date
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppConstants.primaryGold.withOpacity(0.1),
                child: Text(
                  initials,
                  style: const TextStyle(color: AppConstants.primaryGold, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.userName,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Row(
                          children: List.generate(5, (index) {
                            return Icon(
                              index < review.rating.round() ? Icons.star : Icons.star_border,
                              color: AppConstants.primaryGold,
                              size: 12,
                            );
                          }),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _formatDate(review.date),
                          style: const TextStyle(color: Colors.white38, fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Review Comment Text
          Text(
            review.comment,
            style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 16),
          
          // Helpful Button
          GestureDetector(
            onTap: () {
              provider.incrementHelpfulness(review.id);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.thumb_up_alt_outlined, 
                  size: 14, 
                  color: review.helpfulnessCount > 0 ? AppConstants.primaryGold : Colors.white38
                ),
                const SizedBox(width: 6),
                Text(
                  review.helpfulnessCount > 0 
                      ? 'Helpful (${review.helpfulnessCount})' 
                      : 'Helpful',
                  style: TextStyle(
                    fontSize: 12, 
                    color: review.helpfulnessCount > 0 ? AppConstants.primaryGold : Colors.white38,
                    fontWeight: review.helpfulnessCount > 0 ? FontWeight.bold : FontWeight.normal
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showWriteReviewBottomSheet(BuildContext context, ShopProvider provider) {
    double selectedRating = 5.0;
    final nameController = TextEditingController(text: 'Alex Harrison');
    final commentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Container(
              padding: EdgeInsets.only(
                top: 24,
                left: 24,
                right: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              decoration: const BoxDecoration(
                color: AppConstants.charcoalGray,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Write a Review',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    
                    // Star Rating Selection
                    const Text(
                      'YOUR RATING',
                      style: TextStyle(fontSize: 11, color: Colors.white38, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        final starVal = index + 1.0;
                        final isSelected = starVal <= selectedRating;
                        return GestureDetector(
                          onTap: () {
                            setModalState(() {
                              selectedRating = starVal;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6.0),
                            child: Icon(
                              isSelected ? Icons.star : Icons.star_border,
                              color: AppConstants.primaryGold,
                              size: 38,
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 24),
                    
                    // Reviewer Name Field
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Your Name',
                        prefixIcon: Icon(Icons.person_outline, size: 20),
                        contentPadding: EdgeInsets.all(16),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Comment/Review Text Field
                    TextField(
                      controller: commentController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Review Details',
                        alignLabelWithHint: true,
                        prefixIcon: Padding(
                          padding: EdgeInsets.only(bottom: 56.0),
                          child: Icon(Icons.rate_review_outlined, size: 20),
                        ),
                        contentPadding: EdgeInsets.all(16),
                      ),
                    ),
                    const SizedBox(height: 28),
                    
                    // Submit Button
                    ElevatedButton(
                      onPressed: () {
                        if (commentController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please write a review comment.')),
                          );
                          return;
                        }
                        
                        provider.addReview(
                          widget.watch.id,
                          nameController.text.trim(),
                          selectedRating,
                          commentController.text.trim(),
                        );
                        
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('Review submitted successfully! Thank you.'),
                            backgroundColor: AppConstants.primaryGold,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text(
                        'SUBMIT REVIEW',
                        style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5, fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
