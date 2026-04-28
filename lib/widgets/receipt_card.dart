import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../theme/colors.dart';
import '../utils/constants.dart';

class ReceiptCard extends StatelessWidget {
  final ExpenseModel expense;

  const ReceiptCard({Key? key, required this.expense}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: Constants.kSpacingS),
          child: Row(
            children: [
              Icon(Icons.receipt_long, color: AppColors.primaryBlue, size: 20),
              SizedBox(width: Constants.kSpacingXS),
              Text(
                'Receipt Proof',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryBlue,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.surfaceGray,
            borderRadius: BorderRadius.circular(Constants.kBorderRadiusMedium),
            border: Border.all(
              color: StatusColors.approved.withOpacity(0.3),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(Constants.kBorderRadiusMedium),
            child: Stack(
              children: [
                // Mock Receipt Background (folded paper effect)
                _buildReceiptBackground(),

                // Receipt Content
                Padding(
                  padding: EdgeInsets.all(Constants.kPaddingSmall),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                expense.merchant,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                '${expense.date.day}/${expense.date.month}/${expense.date.year}',
                                style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: StatusColors.verified.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'VERIFIED',
                              style: TextStyle(
                                color: StatusColors.verified,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 8),

                      // Items (mock)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildReceiptLine('Deluxe Room', 'Rs 7,200'),
                            _buildReceiptLine('Service Charge', 'Rs 480'),
                            _buildReceiptLine('Tax', 'Rs 320'),
                            Spacer(),
                            Divider(height: 1, color: Colors.grey.shade400),
                          ],
                        ),
                      ),

                      // Total
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('TOTAL', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                          Text(
                            MoneyFormatter.formatFull(expense.amount),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryGreen,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 4),

                      // Footer + OCR badge
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'OCR Extracted ✓',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppColors.primaryGreen,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.verified,
                            color: AppColors.primaryGreen,
                            size: 16,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Receipt fold shadow
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 20,
                    height: 30,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                        colors: [
                          Colors.black.withOpacity(0.1),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: Constants.kSpacingXS),

        // Action buttons
        Row(
          children: [
            IconButton(
              onPressed: () => _showReceiptActions(context),
              icon: Icon(Icons.zoom_in, size: 20),
              tooltip: AccessibilityLabels.scanReceipt,
            ),
            SizedBox(width: Constants.kSpacingXS),
            TextButton.icon(
              onPressed: () => _verifyReceipt(context),
              icon: Icon(Icons.security, size: 16),
              label: Text('Re-verify'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReceiptBackground() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(Constants.kBorderRadiusMedium),
      ),
    );
  }

  Widget _buildReceiptLine(String item, String price) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(item, style: TextStyle(fontSize: 12))),
          Text(price, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  void _showReceiptActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.visibility),
              title: Text('View Full Receipt'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Icon(Icons.download),
              title: Text('Download PDF'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Icon(Icons.security),
              title: Text('Verify Authenticity'),
              trailing: Icon(Icons.verified, color: AppColors.primaryGreen),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  void _verifyReceipt(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 8),
            Text('Receipt verified via OCR ✓'),
          ],
        ),
        backgroundColor: AppColors.primaryGreen,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}