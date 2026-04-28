enum NotificationType {
  newExpense,
  approvalNeeded,
  paymentDue,
  overdue,
  groupActivity,
  trustWarning
}

class NotificationModel {
  final String id;
  final NotificationType type;
  final String title;
  final String message;
  final DateTime timestamp;
  final bool isRead;

  NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.timestamp,
    this.isRead = false,
  });
}