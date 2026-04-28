import 'package:flutter/material.dart';

import '../theme/colors.dart';


class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedMethod = 'paypal'; // Default selected

  final List<PaymentOption> _paymentOptions = [
    PaymentOption(
      id: 'khalti',
      title: 'Khalti',
      icon: Icons.payment,
      color: Colors.purple,
    ),
    PaymentOption(
      id: 'esewa',
      title: 'eSewa',
      imageUrl: Image.network(
        "https://e7.pngegg.com/pngimages/261/608/png-clipart-esewa-zone-office-bayalbas-google-play-iphone-iphone-electronics-text.png",
        width: 24,
        height: 24,
        fit: BoxFit.cover,
      ),
      color: Colors.green,
    ),
    PaymentOption(
      id: 'apple_pay',
      title: 'Apple Pay',
      icon: Icons.apple,
      color: Colors.black,
    ),
    PaymentOption(
      id: 'card_0000',
      title: '**** **** **** 0000',
      icon: Icons.credit_card,
      color: Colors.purple,
    ),
  ];

  void _onMethodSelected(String? id) {
    setState(() {
      _selectedMethod = id;
    });
  }

  void _onAddNewCard() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add new card flow would open here')),
    );
  }

  void _onNext() {
    String selectedTitle = _paymentOptions.firstWhere(
          (option) => option.id == _selectedMethod,
      orElse: () => const PaymentOption(id: '', title: 'None', icon: Icons.error, color: Colors.red),
    ).title;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Selected payment method: $selectedTitle')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Choose Payments Method',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
        elevation: 0,
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,

        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primaryGreen,
                AppColors.primaryGreen.withOpacity(0.85),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(18),
            bottomRight: Radius.circular(18),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Payment methods card
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Payment options list
                    ..._paymentOptions.asMap().entries.map((entry) {
                      final index = entry.key;
                      final option = entry.value;
                      return Column(
                        children: [
                          _buildPaymentRow(option),
                          if (index < _paymentOptions.length - 1)
                            const Divider(height: 1, indent: 16, endIndent: 16),
                        ],
                      );
                    }).toList(),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    // Add new card row
                    _buildAddNewCardRow(),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Next button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Next'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentRow(PaymentOption option) {
    final isSelected = _selectedMethod == option.id;

    return InkWell(
      onTap: () => _onMethodSelected(option.id),
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Row(
          children: [
            // Icon
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: option.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                option.icon,
                color: option.color,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            // Title
            Expanded(
              child: Text(
                option.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            // Radio button
            Radio<String>(
              value: option.id,
              groupValue: _selectedMethod,
              onChanged: _onMethodSelected,
              activeColor: Colors.black,
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddNewCardRow() {
    return InkWell(
      onTap: _onAddNewCard,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.add_circle_outline,
                color: Colors.black,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Text(
                '+ Add New Card',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Colors.grey,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentOption {
  final String id;
  final String title;
  final IconData? icon;
  final Image? imageUrl;
  final Color color;

  const PaymentOption({
    required this.id,
    required this.title,
    this.icon,
    this.imageUrl,
    required this.color,
  });
}