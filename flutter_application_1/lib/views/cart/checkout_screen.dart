import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/shop_provider.dart';
import '../../utils/constants.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int currentStep = 0;

  @override
  Widget build(BuildContext context) {
    final shopProvider = Provider.of<ShopProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('CHECKOUT')),
      body: Stepper(
        type: StepperType.horizontal,
        currentStep: currentStep,
        onStepContinue: () {
          if (currentStep < 2) {
            setState(() => currentStep++);
          } else {
            _showOrderSuccess(context, shopProvider);
          }
        },
        onStepCancel: () {
          if (currentStep > 0) {
            setState(() => currentStep--);
          }
        },
        steps: [
          Step(
            title: const Text('Address'),
            isActive: currentStep >= 0,
            content: _buildAddressForm(),
          ),
          Step(
            title: const Text('Payment'),
            isActive: currentStep >= 1,
            content: _buildPaymentForm(),
          ),
          Step(
            title: const Text('Confirm'),
            isActive: currentStep >= 2,
            content: _buildOrderSummary(shopProvider),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressForm() {
    return Column(
      children: [
        const TextField(decoration: InputDecoration(labelText: 'Full Name')),
        const SizedBox(height: 16),
        const TextField(decoration: InputDecoration(labelText: 'Shipping Address')),
        const SizedBox(height: 16),
        Row(
          children: [
            const Expanded(child: TextField(decoration: InputDecoration(labelText: 'City'))),
            const SizedBox(width: 16),
            const Expanded(child: TextField(decoration: InputDecoration(labelText: 'Zip Code'))),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Payment Method', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildPaymentOption('Credit/Debit Card', Icons.credit_card, true),
        _buildPaymentOption('PayPal', Icons.account_balance_wallet, false),
        _buildPaymentOption('Apple Pay', Icons.apple, false),
        const SizedBox(height: 16),
        const TextField(decoration: InputDecoration(labelText: 'Card Number', prefixIcon: Icon(Icons.credit_card))),
        const SizedBox(height: 16),
        Row(
          children: [
            const Expanded(child: TextField(decoration: InputDecoration(labelText: 'Expiry Date'))),
            const SizedBox(width: 16),
            const Expanded(child: TextField(decoration: InputDecoration(labelText: 'CVV'))),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentOption(String title, IconData icon, bool selected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppConstants.charcoalGray,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: selected ? AppConstants.primaryGold : Colors.white10),
      ),
      child: Row(
        children: [
          Icon(icon, color: selected ? AppConstants.primaryGold : Colors.white54),
          const SizedBox(width: 12),
          Text(title),
          const Spacer(),
          if (selected) const Icon(Icons.check_circle, color: AppConstants.primaryGold, size: 20),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(ShopProvider shopProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Review your items', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        ...shopProvider.cart.map((watch) => Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${watch.brand} ${watch.name}', style: const TextStyle(fontSize: 13)),
              Text('\$${watch.price.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        )),
        const Divider(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Grand Total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('\$${shopProvider.totalAmount.toStringAsFixed(0)}', 
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppConstants.primaryGold)),
          ],
        ),
      ],
    );
  }

  void _showOrderSuccess(BuildContext context, ShopProvider shopProvider) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppConstants.charcoalGray,
        title: const Icon(Icons.check_circle, color: AppConstants.primaryGold, size: 80),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('ORDER PLACED!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 2)),
            const SizedBox(height: 12),
            const Text('Your luxury timepiece is on its way.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                shopProvider.cart.clear(); // Clear cart
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('BACK TO HOME'),
            ),
          ),
        ],
      ),
    );
  }
}
