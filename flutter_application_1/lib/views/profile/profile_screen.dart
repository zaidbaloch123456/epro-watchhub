import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../admin/admin_dashboard.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MY PROFILE')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: AppConstants.charcoalGray,
              child: Icon(Icons.person, size: 80, color: AppConstants.primaryGold),
            ),
            const SizedBox(height: 16),
            const Text('Alex Harrison', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('alex.h@watchhub.com', style: TextStyle(color: Colors.white54)),
            const SizedBox(height: 32),
            
            _buildProfileItem(context, Icons.admin_panel_settings_outlined, 'Admin Panel', target: const AdminDashboard()),
            _buildProfileItem(context, Icons.shopping_bag_outlined, 'Order History'),
            _buildProfileItem(context, Icons.location_on_outlined, 'Shipping Addresses'),
            _buildProfileItem(context, Icons.payment_outlined, 'Payment Methods'),
            _buildProfileItem(context, Icons.settings_outlined, 'Account Settings'),
            _buildProfileItem(context, Icons.notifications_outlined, 'Notifications'),
            const SizedBox(height: 24),
            _buildProfileItem(context, Icons.logout, 'Log Out', isLogout: true),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(BuildContext context, IconData icon, String title, {Widget? target, bool isLogout = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppConstants.charcoalGray,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: isLogout ? Colors.redAccent : AppConstants.primaryGold),
        title: Text(title, style: TextStyle(color: isLogout ? Colors.redAccent : Colors.white)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white24),
        onTap: () {
          if (target != null) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => target));
          }
        },
      ),
    );
  }
}
