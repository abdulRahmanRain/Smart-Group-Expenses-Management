import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../theme/colors.dart';

class ApprovalChip extends StatelessWidget {
  final String status;

  const ApprovalChip({Key? key, required this.status}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = StatusColors.getStatusColor(status);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(Constants.kBorderRadiusSmall),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getStatusIcon(),
            color: color,
            size: 16,
          ),
          SizedBox(width: 4),
          Text(
            status.toUpperCase(),
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getStatusIcon() {
    switch (status.toLowerCase()) {
      case 'pending':
        return Icons.schedule;
      case 'approved':
        return Icons.check_circle;
      case 'locked':
        return Icons.lock;
      case 'disputed':
        return Icons.flag;
      default:
        return Icons.help_outline;
    }
  }
}