import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/watch_model.dart';
import '../../utils/constants.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../cart/cart_screen.dart';

import 'package:provider/provider.dart';
import '../../services/shop_provider.dart';
import 'components/reviews_section.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Watch watch;

  const ProductDetailsScreen({super.key, required this.watch});

  @override
  Widget build(BuildContext context) {
    final shopProvider = Provider.of<ShopProvider>(context);
    final watch = shopProvider.watches.firstWhere((w) => w.id == this.watch.id, orElse: () => this.watch);
    final isFavorite = shopProvider.isInWishlist(watch.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'watch_${watch.id}',
                child: Image.network(
                  watch.imageUrls[0],
                  fit: BoxFit.cover,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? AppConstants.primaryGold : Colors.white,
                ),
                onPressed: () => shopProvider.toggleWishlist(watch.id),
              ),
              IconButton(
                icon: const Icon(Icons.share_outlined),
                onPressed: () {
                  _showShareSheet(context, watch);
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        watch.brand.toUpperCase(),
                        style: const TextStyle(
                          color: AppConstants.primaryGold,
                          letterSpacing: 2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: AppConstants.primaryGold, size: 20),
                          const SizedBox(width: 4),
                          Text(
                            watch.rating.toString(),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            ' (${watch.reviewCount})',
                            style: const TextStyle(color: Colors.white54),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    watch.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '\$${watch.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 24,
                      color: AppConstants.secondarySilver,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    watch.description,
                    style: const TextStyle(
                      color: Colors.white70,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Specifications',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...watch.specifications.entries.map((entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(entry.key, style: const TextStyle(color: Colors.white54)),
                        Text(entry.value.toString(), style: const TextStyle(fontWeight: FontWeight.w500)),
                      ],
                    ),
                  )),
                  WatchReviewsSection(watch: watch),
                  const SizedBox(height: 100), // Space for bottom button
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(
          color: AppConstants.charcoalGray,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, -5)),
          ],
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CartScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: AppConstants.primaryGold),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.shopping_bag_outlined, color: AppConstants.primaryGold),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  shopProvider.addToCart(watch);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${watch.name} added to cart'),
                      backgroundColor: AppConstants.primaryGold,
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                child: const Text('ADD TO CART'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showShareSheet(BuildContext context, Watch watch) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: AppConstants.charcoalGray,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Share Timepiece',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildShareOption(context, Icons.link, 'Copy Link', () {
                  debugPrint('Copy Link clicked');
                  Clipboard.setData(ClipboardData(text: 'https://watchhub.com/product/${watch.id}'));
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Link copied to clipboard!')),
                  );
                }),
                _buildShareOption(context, Icons.message_outlined, 'WhatsApp', () async {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Opening WhatsApp...'), duration: Duration(seconds: 1)));
                  final text = 'Check out this ${watch.brand} ${watch.name} for \$${watch.price.toStringAsFixed(0)} on WatchHub!';
                  final url = Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}');
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                }),
                _buildShareOption(context, Icons.email_outlined, 'Email', () async {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Opening Email...'), duration: Duration(seconds: 1)));
                  final subject = 'Exclusive Watch: ${watch.name}';
                  final body = 'I found this amazing watch on WatchHub: ${watch.brand} ${watch.name}.\n\nPrice: \$${watch.price.toStringAsFixed(0)}\n\nCheck it out!';
                  final url = Uri.parse('mailto:?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}');
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                }),
                _buildShareOption(context, Icons.more_horiz, 'More', () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Opening share options...'), duration: Duration(seconds: 1)));
                  Share.share(
                    '${watch.brand} ${watch.name} - \$${watch.price.toStringAsFixed(0)}\n\n${watch.description}',
                    subject: 'Exclusive Watch Offer: ${watch.name}',
                  );
                }),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildShareOption(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: AppConstants.primaryGold),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.white54)),
        ],
      ),
    );
  }
}

