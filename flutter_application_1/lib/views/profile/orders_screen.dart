import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import 'tracking_screen.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock orders
    final orders = [
      {'id': 'ORD-9921', 'date': '12 May 2026', 'status': 'In Transit', 'total': 10500.0},
      {'id': 'ORD-8842', 'date': '05 May 2026', 'status': 'Delivered', 'total': 6400.0},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('ORDER HISTORY')),
      body: orders.isEmpty
          ? const Center(child: Text('No orders yet', style: TextStyle(color: Colors.white54)))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppConstants.charcoalGray,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(order['id'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: order['status'] == 'Delivered' ? Colors.green.withOpacity(0.2) : AppConstants.primaryGold.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              order['status'] as String,
                              style: TextStyle(
                                color: order['status'] == 'Delivered' ? Colors.green : AppConstants.primaryGold,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 32, color: Colors.white10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Date', style: TextStyle(color: Colors.white54, fontSize: 12)),
                              Text(order['date'] as String, style: const TextStyle(fontWeight: FontWeight.w500)),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text('Total Amount', style: TextStyle(color: Colors.white54, fontSize: 12)),
                              Text('\$${(order['total'] as double).toStringAsFixed(0)}', 
                                style: const TextStyle(color: AppConstants.primaryGold, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TrackingScreen(
                                  orderId: order['id'] as String,
                                  status: order['status'] as String,
                                ),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.white24)),
                          child: const Text('TRACK ORDER', style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
