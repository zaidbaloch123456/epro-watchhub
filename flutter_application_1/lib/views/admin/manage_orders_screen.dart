import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class ManageOrdersScreen extends StatefulWidget {
  const ManageOrdersScreen({super.key});

  @override
  State<ManageOrdersScreen> createState() => _ManageOrdersScreenState();
}

class _ManageOrdersScreenState extends State<ManageOrdersScreen> {
  final List<Map<String, dynamic>> _orders = [
    {'id': 'ORD-9921', 'customer': 'John Doe', 'date': '12 May 2026', 'status': 'In Transit', 'total': 10500.0},
    {'id': 'ORD-8842', 'customer': 'Jane Smith', 'date': '05 May 2026', 'status': 'Delivered', 'total': 6400.0},
    {'id': 'ORD-7715', 'customer': 'Robert Wilson', 'date': '14 May 2026', 'status': 'Processing', 'total': 25000.0},
    {'id': 'ORD-6602', 'customer': 'Emily Brown', 'date': '15 May 2026', 'status': 'Pending', 'total': 8900.0},
  ];

  void _updateStatus(int index, String newStatus) {
    setState(() {
      _orders[index]['status'] = newStatus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MANAGE ORDERS'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _orders.length,
        itemBuilder: (context, index) {
          final order = _orders[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppConstants.charcoalGray,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(order['id'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(order['customer'], style: const TextStyle(color: Colors.white54, fontSize: 12)),
                      ],
                    ),
                    _buildStatusBadge(order['status']),
                  ],
                ),
                const Divider(height: 32, color: Colors.white10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Total Amount', style: TextStyle(color: Colors.white54, fontSize: 12)),
                        Text('\$${order['total'].toStringAsFixed(0)}', 
                          style: const TextStyle(color: AppConstants.primaryGold, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Row(
                      children: [
                        const Text('Update Status: ', style: TextStyle(color: Colors.white54, fontSize: 12)),
                        const SizedBox(width: 8),
                        _buildStatusPicker(index, order['status']),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    switch (status) {
      case 'Delivered':
        color = Colors.green;
        break;
      case 'In Transit':
        color = Colors.blue;
        break;
      case 'Processing':
        color = Colors.orange;
        break;
      case 'Pending':
        color = Colors.redAccent;
        break;
      default:
        color = Colors.white54;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        status,
        style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildStatusPicker(int index, String currentStatus) {
    return PopupMenuButton<String>(
      onSelected: (value) => _updateStatus(index, value),
      child: const Icon(Icons.edit_road_outlined, color: AppConstants.primaryGold, size: 20),
      itemBuilder: (context) => [
        'Pending',
        'Processing',
        'In Transit',
        'Delivered',
        'Cancelled',
      ].map((status) => PopupMenuItem(
        value: status,
        child: Text(status),
      )).toList(),
    );
  }
}
