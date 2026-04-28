import 'package:flutter/material.dart';
import '../theme/colors.dart';

class TrustBadge extends StatelessWidget {
  final double trustScore;
  final double size;

  const TrustBadge({
    Key? key,
    required this.trustScore,
    this.size = 32,
  }) : super(key: key);

  Color get _badgeColor {
    if (trustScore >= 90) return AppColors.primaryGreen;
    if (trustScore >= 80) return Color(0xFFF59E0B);
    return AppColors.errorRed;
  }

  IconData get _icon {
    if (trustScore >= 90) return Icons.verified;
    if (trustScore >= 80) return Icons.schedule;
    return Icons.warning;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _badgeColor.withOpacity(0.1),
        shape: BoxShape.circle,
        border: Border.all(color: _badgeColor, width: 2),
      ),
      child: Icon(
        _icon,
        color: _badgeColor,
        size: size * 0.6,
      ),
    );
  }
}