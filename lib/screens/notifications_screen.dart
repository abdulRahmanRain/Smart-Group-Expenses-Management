import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/expense_provider.dart';
import '../models/notification.dart';
import '../utils/constants.dart';
import '../theme/colors.dart';

class NotificationsScreen extends ConsumerWidget {
  NotificationsScreen({super.key});

  final List<NotificationModel> _demoNotifications = [
    NotificationModel(
      id: '1',
      type: NotificationType.approvalNeeded,
      title: 'Hotel Barahi needs approval',
      message: 'Your share: Rs 2,000 • Pokhara Trip',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    NotificationModel(
      id: '2',
      type: NotificationType.paymentDue,
      title: 'Payment due today',
      message: 'Rs 2,000 • 3 of 4 members paid',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    NotificationModel(
      id: '3',
      type: NotificationType.newExpense,
      title: 'New expense added',
      message: 'Office lunch - Rs 800 • Equal split',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    NotificationModel(
      id: '4',
      type: NotificationType.overdue,
      title: 'Overdue: Flat Rent',
      message: 'Rs 5,000 due 2 days ago',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pendingApprovals = ref.watch(pendingApprovalsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          Badge(
            label: Text('${pendingApprovals.length}'),
            child: const Icon(Icons.notifications),
          ),
        ],
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            TabBar(
              labelColor: AppColors.primaryGreen,
              indicatorColor: AppColors.primaryGreen,
              tabs: [
                const Tab(text: 'All'),
                Tab(text: 'Pending (${pendingApprovals.length})'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildNotificationsList(context, _demoNotifications),
                  _buildPendingApprovalsList(context, pendingApprovals),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _markAllRead(context),
        backgroundColor: AppColors.primaryBlue,
        child: const Icon(Icons.mark_chat_read),
      ),
    );
  }

  // ===================== NOTIFICATIONS LIST =====================

  Widget _buildNotificationsList(
      BuildContext context,
      List<NotificationModel> notifications,
      ) {
    if (notifications.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_off, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('No notifications'),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];

        return Dismissible(
          key: ValueKey(notification.id),
          background: Container(
            color: AppColors.primaryGreen,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 20),
            child: const Icon(Icons.check, color: Colors.white),
          ),
          onDismissed: (_) => _markAsRead(notification.id),
          child: NotificationCard(
            notification: notification,
            onTap: () => _handleNotificationTap(context, notification),
          ),
        );
      },
    );
  }

  // ===================== PENDING APPROVALS =====================

  Widget _buildPendingApprovalsList(
      BuildContext context,
      List<dynamic> approvals,
      ) {
    if (approvals.isEmpty) {
      return const Center(child: Text('No pending approvals'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: approvals.length,
      itemBuilder: (context, index) {
        final item = approvals[index];

        return Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.receipt)),
            title: Text(item.merchant),
            subtitle: Text('Rs ${item.myShare.toStringAsFixed(0)}'),
            trailing: ElevatedButton(
              onPressed: () => _approveExpense(context, item.id),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGreen,
              ),
              child: const Text('Approve'),
            ),
          ),
        );
      },
    );
  }

  // ===================== ACTION METHODS =====================

  void _markAllRead(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All notifications marked as read')),
    );
  }

  void _markAsRead(String id) {
    debugPrint('Marked notification $id as read');
  }

  void _handleNotificationTap(
      BuildContext context,
      NotificationModel notification,
      ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Opened: ${notification.title}')),
    );
  }

  void _approveExpense(BuildContext context, String id) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Approved expense $id')),
    );
  }
}

// ===================== NOTIFICATION CARD =====================

class NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback? onTap;

  const NotificationCard({
    super.key,
    required this.notification,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getColor(notification.type);

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(_getIcon(notification.type), color: color),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.message,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ),

              if (!notification.isRead)
                const Icon(Icons.circle, size: 10, color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIcon(NotificationType type) {
    switch (type) {
      case NotificationType.approvalNeeded:
        return Icons.pending_actions;
      case NotificationType.paymentDue:
        return Icons.payment;
      case NotificationType.overdue:
        return Icons.warning;
      case NotificationType.newExpense:
        return Icons.receipt;
      case NotificationType.groupActivity:
        return Icons.group;
      case NotificationType.trustWarning:
        return Icons.shield;
    }
  }

  Color _getColor(NotificationType type) {
    switch (type) {
      case NotificationType.approvalNeeded:
        return Colors.orange;
      case NotificationType.paymentDue:
        return Colors.blue;
      case NotificationType.overdue:
        return Colors.red;
      case NotificationType.newExpense:
        return Colors.green;
      case NotificationType.groupActivity:
        return Colors.blue;
      case NotificationType.trustWarning:
        return Colors.red;
    }
  }
}