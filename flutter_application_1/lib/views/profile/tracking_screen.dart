import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class TrackingScreen extends StatelessWidget {
  final String orderId;
  final String status;

  const TrackingScreen({
    super.key,
    required this.orderId,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TRACK ORDER'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderInfo(),
            const SizedBox(height: 40),
            const Text(
              'Order Status',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            _buildTimeline(),
            const SizedBox(height: 40),
            _buildDeliveryInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderInfo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppConstants.charcoalGray,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Order ID',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
              const SizedBox(height: 4),
              Text(
                orderId,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppConstants.primaryGold.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppConstants.primaryGold.withOpacity(0.3)),
            ),
            child: Text(
              status,
              style: const TextStyle(
                color: AppConstants.primaryGold,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline() {
    final List<Map<String, dynamic>> steps = [
      {'title': 'Order Placed', 'time': '12 May, 10:30 AM', 'isDone': true},
      {'title': 'Order Processed', 'time': '12 May, 02:15 PM', 'isDone': true},
      {'title': 'In Transit', 'time': '13 May, 09:00 AM', 'isDone': status == 'In Transit' || status == 'Delivered'},
      {'title': 'Delivered', 'time': 'Expected by 15 May', 'isDone': status == 'Delivered'},
    ];

    return Column(
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final bool isLast = index == steps.length - 1;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: step['isDone'] ? AppConstants.primaryGold : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: step['isDone'] ? AppConstants.primaryGold : Colors.white24,
                      width: 2,
                    ),
                  ),
                  child: step['isDone']
                      ? const Icon(Icons.check, size: 12, color: Colors.black)
                      : null,
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height: 50,
                    color: step['isDone'] ? AppConstants.primaryGold : Colors.white10,
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step['title'],
                    style: TextStyle(
                      color: step['isDone'] ? Colors.white : Colors.white54,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    step['time'],
                    style: const TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildDeliveryInfo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppConstants.charcoalGray,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white10,
            child: Icon(Icons.local_shipping, color: AppConstants.primaryGold),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Shipping Address',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
                SizedBox(height: 4),
                Text(
                  '123 Luxury Avenue, Beverly Hills, CA 90210',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
