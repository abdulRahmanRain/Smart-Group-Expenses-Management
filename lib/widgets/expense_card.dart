import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../theme/colors.dart';
import '../utils/constants.dart';
import '../widgets/approval_chip.dart';
import '../widgets/trust_badge.dart';
import '../widgets/receipt_card.dart';

class ExpenseCard extends StatelessWidget {
  final ExpenseModel expense;

  const ExpenseCard({Key? key, required this.expense}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: Constants.kSpacingM),
      child: Padding(
        padding: EdgeInsets.all(Constants.kPaddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Merchant + Status
            Row(
              children: [
                Icon(
                  Icons.receipt,
                  color: StatusColors.getStatusColor(expense.status.name),
                ),
                SizedBox(width: Constants.kSpacingS),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        expense.merchant,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        '${expense.date.day}/${expense.date.month} • ${MoneyFormatter.formatFull(expense.amount)}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
                ApprovalChip(status: expense.status.name),
              ],
            ),

            SizedBox(height: Constants.kSpacingM),

            // Your Share
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(Constants.kPaddingSmall),
              decoration: BoxDecoration(
                color: StatusColors.getStatusColor(expense.status.name).withOpacity(0.1),
                borderRadius: BorderRadius.circular(Constants.kBorderRadiusSmall),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Your share:', style: Theme.of(context).textTheme.bodyMedium),
                  Text(
                    MoneyFormatter.formatFull(expense.myShare),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: StatusColors.getStatusColor(expense.status.name),
                    ),
                  ),
                ],
              ),
            ),

            if (expense.receiptImage != null) ...[
              SizedBox(height: Constants.kSpacingM),
              ReceiptCard(expense: expense),
            ],

            // Action Buttons
            if (expense.status == ExpenseStatus.pending)
              Padding(
                padding: EdgeInsets.only(top: Constants.kSpacingM),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {}, // Approve action
                        icon: Icon(Icons.check, size: 18),
                        label: Text('Approve'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryGreen,
                        ),
                      ),
                    ),
                    SizedBox(width: Constants.kSpacingS),
                    ElevatedButton.icon(
                      onPressed: () {}, // Dispute action
                      icon: Icon(Icons.flag, size: 18),
                      label: Text('Dispute'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.errorRed,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}