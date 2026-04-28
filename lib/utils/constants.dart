import 'package:flutter/material.dart';
import '../theme/colors.dart';

/// SmartSplit Groups - Design Constants & Utilities
class Constants {
  // Spacing
  static const double kPaddingSmall = 8.0;
  static const double kPaddingMedium = 16.0;
  static const double kPaddingLarge = 24.0;
  static const double kSpacingXS = 4.0;
  static const double kSpacingS = 8.0;
  static const double kSpacingM = 12.0;
  static const double kSpacingL = 16.0;
  static const double kSpacingXL = 24.0;

  // Border Radius
  static const double kBorderRadiusSmall = 8.0;
  static const double kBorderRadiusMedium = 12.0;
  static const double kBorderRadiusLarge = 16.0;
  static const double kBorderRadiusXLarge = 24.0;

  // Currency & Formatting
  static const String currencySymbol = 'Rs ';
  static const String currencyCode = 'NPR';
  static const int currencyDecimals = 0;

  // App Configuration
  static const int maxGroupMembers = 20;
  static const int maxGroupSizeForDemo = 6;
  static const Duration settlementWindow = Duration(days: 1);
  static const Duration reminderT3 = Duration(days: 3);
  static const Duration reminderT1 = Duration(days: 1);

  // Trust Score Thresholds
  static const double trustScoreTrusted = 90.0;
  static const double trustScoreOnTime = 80.0;
  static const double trustScoreLate = 70.0;

  // Animation Durations
  static const Duration fastAnimation = Duration(milliseconds: 200);
  static const Duration normalAnimation = Duration(milliseconds: 400);
  static const Duration slowAnimation = Duration(milliseconds: 600);

  // Screen Dimensions (responsive)
  static double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;
  static double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;
  static bool isTablet(BuildContext context) => screenWidth(context) > 600;
}

/// Category Icons Mapping
class CategoryIcons {
  static const Map<String, String> icons = {
    'trip': '🏔️',
    'rent': '🏠',
    'dining': '🍽️',
    'shopping': '🛒',
    'subscription': '📺',
    'custom': '⚙️',
    'travel': '✈️',
    'food': '🍕',
    'hotel': '🏨',
  };

  static String getIcon(String category) => icons[category.toLowerCase()] ?? '💳';
}

/// Status Colors for Chips & Badges
class StatusColors {
  static const Color pending = AppColors.accentOrange;
  static const Color approved = AppColors.primaryGreen;
  static const Color locked = AppColors.primaryBlue;
  static const Color disputed = AppColors.errorRed;
  static const Color overdue = Color(0xFFDC2626);
  static const Color settled = Color(0xFF059669);

  static get verified => null;

  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return pending;
      case 'approved':
      case 'verified':
        return approved;
      case 'locked':
        return locked;
      case 'disputed':
      case 'dispute':
        return disputed;
      case 'overdue':
        return overdue;
      case 'settled':
        return settled;
      default:
        return AppColors.textLight;
    }
  }
}

/// Demo Member Avatars
class DemoAvatars {
  static const List<String> avatars = [
    '👤', '🧑', '👩', '🧔', '👱', '👨',
    '👦', '👧', '🧒', '👴', '👵'
  ];

  static String getRandomAvatar() {
    return avatars[DateTime.now().millisecond % avatars.length];
  }
}

/// Financial Formatting Utilities
class MoneyFormatter {
  static String format(double amount) {
    if (amount >= 10000000) {
      return '${(amount / 10000000).toStringAsFixed(1)} Cr';
    } else if (amount >= 100000) {
      return '${(amount / 100000).toStringAsFixed(1)} L';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}K';
    }
    return amount.toStringAsFixed(Constants.currencyDecimals);
  }

  static String formatFull(double amount) {
    return '${Constants.currencySymbol}${amount.toStringAsFixed(Constants.currencyDecimals)}';
  }

  static String formatShare(double amount, int members) {
    final share = amount / members;
    return formatFull(share);
  }
}

/// Screen Breakpoints
class Breakpoints {
  static const double mobileSmall = 360;
  static const double mobileMedium = 414;
  static const double tabletSmall = 600;
  static const double tabletLarge = 1024;

  static bool isMobileSmall(BuildContext context) => Constants.screenWidth(context) <= mobileSmall;
  static bool isMobile(BuildContext context) => Constants.screenWidth(context) <= tabletSmall;
}

/// Empty State Messages
class EmptyStates {
  static const String noGroups = 'No groups yet.\nTap + to create your first group.';
  static const String noExpenses = 'No expenses yet.\nAdd your first shared payment.';
  static const String noNotifications = 'All caught up!\nYou\'re good to go.';
  static const String noBalances = 'Perfectly balanced.\nNothing owed or owing.';
}

/// Error Messages
class ErrorMessages {
  static const String offlineMode = 'Offline now.\nExpense saved and will sync later.';
  static const String lowBalance = 'Low balance.\nPay partial amount or top up wallet.';
  static const String networkError = 'Connection issue.\nTrying again in a moment...';
  static const String invalidAmount = 'Please enter a valid amount.';
}

/// Accessibility Labels
class AccessibilityLabels {
  static const String payButton = 'Pay Now - One tap settlement';
  static const String approveButton = 'Approve expense share';
  static const String disputeButton = 'Dispute this expense';
  static const String scanReceipt = 'Scan receipt with camera';
}

/// Local Storage Keys
class StorageKeys {
  static const String onboardedKey = 'user_onboarded';
  static final String demoResetKey = 'demo_reset_${DateTime.now().year}';
  static const String currentUserKey = 'current_user';
  static const String groupsKey = 'demo_groups';
}

/// Notification Timing (for mock reminders)
class ReminderTiming {
  static const Duration instant = Duration(seconds: 0);
  static const Duration t3Days = Duration(days: 3);
  static const Duration t1Day = Duration(days: 1);
  static const Duration dueDate = Duration(hours: 24);
  static const Duration overdueGrace = Duration(days: 7);
}

/// Social Nudge Messages (Behavioral Psychology)
class SocialNudges {
  static const List<String> paymentNudges = [
    '3 of 4 members already paid – you\'re the last one!',
    'Alex just settled for Pokhara Trip 👍',
    'Everyone else paid – settle to keep your trust score!',
    'Group trip balance updating... your turn?',
    'Maintain your Trusted status – settle now!',
  ];

  static String getRandomNudge() {
    return SocialNudges.paymentNudges[
    DateTime.now().millisecond % SocialNudges.paymentNudges.length
    ];
  }
}

/// Quick Action Strings
class QuickActions {
  static const String createGroup = 'Create Group';
  static const String addExpense = 'Add Expense';
  static const String settleUp = 'Settle Up';
  static const String scanReceipt = 'Scan Receipt';
}

/// Hackathon Demo Strings
class HackathonDemo {
  static const String tagline = 'One person pays now. Everyone settles smartly later.';
  static const String demoGroup = 'Pokhara Trip';
  static const String demoExpense = 'Hotel Barahi - Rs 8,000';
  static const String demoFlow = 'Create → Add → Approve → Balance → Settle';
}