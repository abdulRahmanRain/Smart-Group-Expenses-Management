import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/group.dart';
import '../models/user.dart';
import '../providers/app_provider.dart';
import '../providers/group_provider.dart';
import '../theme/colors.dart';
import '../utils/constants.dart';
import '../widgets/trust_badge.dart';

class ProfileScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final groups = ref.watch(groupsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () => _showSettings(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Constants.kPaddingLarge),
        child: Column(
          children: [
            // Profile Header
            _buildProfileHeader(context, user),

            SizedBox(height: Constants.kSpacingXL),

            // Trust Score Section
            _buildTrustSection(context, user),

            SizedBox(height: Constants.kSpacingXL),

            // Stats Cards
            _buildStatsCards(context, user, groups),

            SizedBox(height: Constants.kSpacingXL),

            // Groups Section
            _buildGroupsSection(context, groups),

            SizedBox(height: Constants.kSpacingL),

            // Reset Demo Button (Hackathon only)
            _buildResetDemoButton(context, ref),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, UserModel user) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(Constants.kPaddingLarge),
        child: Row(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: user.trustColor.withOpacity(0.2),
              child: Text(
                user.avatar,
                style: TextStyle(fontSize: 32),
              ),
            ),
            SizedBox(width: Constants.kSpacingL),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    'Joined ${DateTime.now().year}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),
            TrustBadge(trustScore: user.trustScore, size: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildTrustSection(BuildContext context, UserModel user) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(Constants.kPaddingLarge),
        child: Column(
          children: [
            Text(
              'Payment Reliability',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: Constants.kSpacingL),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: user.trustScore / 100,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation(user.trustColor),
                  ),
                ),
                SizedBox(width: Constants.kSpacingM),
                Text(
                  '${user.trustScore.toStringAsFixed(1)}%',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: user.trustColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: Constants.kSpacingM),
            Text(
              user.trustLabel,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: user.trustColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCards(BuildContext context, UserModel user, List<GroupModel> groups) {
    final totalOwed = groups.fold<double>(0, (sum, g) => sum + g.totalOwedToMe);
    final totalOwe = groups.fold<double>(0, (sum, g) => sum + g.totalIOwe);
    final totalGroups = groups.length;

    return Row(
      children: [
        Expanded(
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(Constants.kPaddingMedium),
              child: Column(
                children: [
                  Icon(Icons.trending_up, color: AppColors.primaryGreen),
                  Text(MoneyFormatter.format(totalOwed), style: Theme.of(context).textTheme.titleMedium),
                  Text('You will get back'),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: Constants.kSpacingM),
        Expanded(
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(Constants.kPaddingMedium),
              child: Column(
                children: [
                  Icon(Icons.trending_down, color: AppColors.errorRed),
                  Text(MoneyFormatter.format(totalOwe), style: Theme.of(context).textTheme.titleMedium),
                  Text('You need to pay'),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: Constants.kSpacingM),
        Expanded(
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(Constants.kPaddingMedium),
              child: Column(
                children: [
                  Icon(Icons.group),
                  Text('$totalGroups', style: Theme.of(context).textTheme.titleMedium),
                  Text('Groups'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGroupsSection(BuildContext context, List<GroupModel> groups) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(Constants.kPaddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Active Groups', style: Theme.of(context).textTheme.titleLarge),
                TextButton(
                  onPressed: () {},
                  child: Text('Manage'),
                ),
              ],
            ),
            SizedBox(height: Constants.kSpacingM),
            ...groups.take(3).map((group) => Padding(
              padding: EdgeInsets.only(bottom: Constants.kSpacingS),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.transparent,
                    child: Text(group.categoryIcon, style: TextStyle(fontSize: 16)),
                  ),
                  SizedBox(width: Constants.kSpacingS),
                  Expanded(child: Text(group.name)),
                  Text('Rs ${group.totalOwedToMe.toStringAsFixed(0)}'),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildResetDemoButton(BuildContext context, WidgetRef ref) {
    return Card(
      color: Colors.orange.withOpacity(0.1),
      child: ListTile(
        leading: Icon(Icons.refresh, color: AppColors.accentOrange),
        title: Text('Reset Demo Data'),
        subtitle: Text('Clears all groups and expenses for fresh demo'),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: () => _confirmResetDemo(context, ref),
        enabled: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Constants.kBorderRadiusSmall),
          side: BorderSide(color: AppColors.accentOrange.withOpacity(0.3)),
        ),
      ),
    );
  }

  void _showSettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SettingsScreen()),
    );
  }

  void _confirmResetDemo(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Reset Demo?'),
        content: Text('This will clear all groups, expenses, and balances. Perfect for fresh hackathon demo.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.errorRed),
            onPressed: () {
              // Reset logic (mock)
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Demo reset! 🎉 Fresh start.'),
                  backgroundColor: AppColors.primaryGreen,
                ),
              );
              Navigator.pop(context);
            },
            child: Text('Reset'),
          ),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: ListView(
        padding: EdgeInsets.all(Constants.kPaddingMedium),
        children: [
          ListTile(
            leading: Icon(Icons.currency_exchange),
            title: Text('Currency'),
            subtitle: Text('NPR - Nepali Rupee'),
            trailing: Icon(Icons.arrow_forward_ios),
          ),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Notifications'),
            subtitle: Text('All reminders enabled'),
            trailing: Switch(value: true, onChanged: (_) {}),
          ),
          ListTile(
            leading: Icon(Icons.privacy_tip),
            title: Text('Privacy'),
            subtitle: Text('Receipts encrypted'),
          ),
          ListTile(
            leading: Icon(Icons.help),
            title: Text('Help & Support'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () => _showHelp(context),
          ),
        ],
      ),
    );
  }

  void _showHelp(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'SmartSplit Groups',
      applicationVersion: 'Hackathon MVP v1.0',
      children: [
        Text('Context-aware shared expense management for Nepal & South Asia.'),
      ],
    );
  }
}