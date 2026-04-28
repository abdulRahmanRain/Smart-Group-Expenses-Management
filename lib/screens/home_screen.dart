import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:smartsplit_groups/screens/add_expense_screen.dart';
import '../providers/app_provider.dart';
import '../providers/group_provider.dart';
import '../providers/expense_provider.dart';
import '../theme/colors.dart';
import '../widgets/group_card.dart';
import '../widgets/balance_card.dart';
import '../widgets/trust_badge.dart';
import '../screens/groups_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/profile_screen.dart';

import 'create_group_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final groups = ref.watch(groupsProvider);
    final pendingApprovals = ref.watch(pendingApprovalsProvider);

    final totalOwedToMe =
    groups.fold<double>(0, (sum, g) => sum + g.totalOwedToMe);
    final totalIOwe =
    groups.fold<double>(0, (sum, g) => sum + g.totalIOwe);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SmartSplit',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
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

      bottomNavigationBar: _buildBottomNav(context),

      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CreateGroupScreen()),
        ),
        backgroundColor: AppColors.primaryGreen,
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(milliseconds: 500));
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Balance Cards
              Row(
                children: [
                  Expanded(
                    child: BalanceCard(
                      title: 'You will get back ',
                      amount: totalOwedToMe,
                      color: AppColors.primaryGreen,
                      icon: Icons.arrow_downward,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: BalanceCard(
                      title: 'You need to pay',
                      amount: totalIOwe,
                      color: AppColors.errorRed,
                      icon: Icons.arrow_upward,
                    ),
                  ),
                ],
              ).animate().slideY(delay: 100.ms),

              const SizedBox(height: 24),

              // Trust + Pending
              Row(
                children: [
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            TrustBadge(
                              trustScore: user.trustScore,
                              size: 48,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              user.trustLabel,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pending approvals',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${pendingApprovals.length}',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ).animate().slideY(delay: 200.ms),

              const SizedBox(height: 24),

              // Quick Actions
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CreateGroupScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.group_add),
                      label: const Text('New Group'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddExpenseScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.receipt_long),
                      label: const Text('Add Expense'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                      ),
                    ),
                  ),
                ],
              ).animate().slideY(delay: 300.ms),

              const SizedBox(height: 24),

              // Active Groups
              Text(
                'Active Groups',
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 16),

              ...groups.take(3).toList().asMap().entries.map(
                    (entry) => GroupCard(group: entry.value)
                    .animate()
                    .fadeIn(delay: (entry.key * 100).ms),
              ),

              if (groups.length > 3)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => GroupsScreen()),
                    ),
                    child: const Text('View all groups'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  BottomNavigationBar _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: 0,
      onTap: (index) {
        switch (index) {
          case 1:
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => GroupsScreen()));
            break;
          case 2:
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => CreateGroupScreen()));
            break;
          case 3:
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => NotificationsScreen()));
            break;
          case 4:
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => ProfileScreen()));
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.dashboard), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Groups'),
        BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline, size: 28), label: ''),
        BottomNavigationBarItem(
            icon: Icon(Icons.notifications), label: 'Notifications'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}