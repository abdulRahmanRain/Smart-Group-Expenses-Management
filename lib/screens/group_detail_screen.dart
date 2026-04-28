import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/group_provider.dart';
import '../providers/expense_provider.dart';
import '../providers/app_provider.dart';

import '../models/group.dart';
import '../models/expense.dart';
import '../models/user.dart';

import '../theme/colors.dart';
import '../utils/constants.dart';

import '../widgets/expense_card.dart';
import '../widgets/balance_card.dart';
import '../widgets/trust_badge.dart';

class GroupDetailScreen extends ConsumerStatefulWidget {
  final String groupId;

  const GroupDetailScreen({Key? key, required this.groupId})
      : super(key: key);

  @override
  ConsumerState<GroupDetailScreen> createState() =>
      _GroupDetailScreenState();
}

class _GroupDetailScreenState extends ConsumerState<GroupDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ---------------- CALCULATIONS ----------------

  double _totalExpense(List<ExpenseModel> expenses) {
    return expenses.fold(0.0, (sum, e) => sum + (e.amount ?? 0));
  }

  double _totalPaid(List<ExpenseModel> expenses) {
    return expenses.fold(0.0, (sum, e) => sum + (e.amount ?? 0));
  }

  double _totalDue(GroupModel group) {
    double due = 0;
    group.balances.forEach((_, value) {
      if (value < 0) due += value.abs();
    });
    return due;
  }

  double _netBalance(GroupModel group, String userId) {
    return group.balances[userId] ?? 0;
  }

  Color _balanceColor(double value) {
    if (value > 0) return AppColors.primaryGreen;
    if (value < 0) return AppColors.errorRed;
    return Colors.grey;
  }

  String _balanceLabel(double value) {
    if (value > 0) return "Gets Back";
    if (value < 0) return "Owes";
    return "Settled";
  }

  // ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    final groupAsync = ref.watch(groupByIdProvider(widget.groupId));
    final expenses = ref.watch(expensesProvider);
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("Group Details"),
      ),
      body: groupAsync.when(
        data: (group) {
          final groupExpenses =
          expenses.where((e) => e.groupId == group.id).toList();

          return Column(
            children: [
              // ---------------- HEADER ----------------
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primaryGreen.withOpacity(0.15),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          child: Text(group.categoryIcon),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                group.name,
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "${group.members.length} members",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        TrustBadge(trustScore: user.trustScore),
                      ],
                    ),

                    SizedBox(height: 12),

                    // USER BALANCE
                    BalanceCard(
                      title: _balanceLabel(
                          _netBalance(group, user.id)),
                      amount: _netBalance(group, user.id).abs(),
                      color: _balanceColor(
                          _netBalance(group, user.id)),
                      icon: Icons.account_balance_wallet,
                    ),

                    SizedBox(height: 12),

                    // ---------------- FINANCIAL SUMMARY ----------------
                    Card(
                      elevation: 0,
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            _miniStat(
                              "Expense",
                              _totalExpense(groupExpenses)
                                  .toStringAsFixed(0),
                              Icons.payments,
                              Colors.blue,
                            ),
                            _miniStat(
                              "Paid",
                              _totalPaid(groupExpenses)
                                  .toStringAsFixed(0),
                              Icons.check_circle,
                              Colors.green,
                            ),
                            _miniStat(
                              "Due",
                              _totalDue(group).toStringAsFixed(0),
                              Icons.warning,
                              Colors.red,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ---------------- TABS ----------------
              TabBar(
                controller: _tabController,
                labelColor: AppColors.primaryGreen,
                tabs: [
                  Tab(text: "Overview"),
                  Tab(text: "Expenses"),
                  Tab(text: "Who Pays"),
                  Tab(text: "Trust"),
                ],
              ),

              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _overviewTab(group, groupExpenses),
                    _expensesTab(groupExpenses),
                    _whoPaysTab(group),
                    _trustTab(group),
                  ],
                ),
              ),
            ],
          );
        },
        loading: () => Center(child: CircularProgressIndicator()),
        error: (e, s) =>
            Center(child: Text("Failed to load group")),
      ),
    );
  }

  // ---------------- TABS ----------------

  Widget _overviewTab(
      GroupModel group, List<ExpenseModel> expenses) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text("Recent Expenses",
            style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        ...expenses.take(5).map((e) => ExpenseCard(expense: e)),
      ],
    );
  }

  Widget _expensesTab(List<ExpenseModel> expenses) {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: expenses.length,
      itemBuilder: (_, i) =>
          ExpenseCard(expense: expenses[i]),
    );
  }

  Widget _whoPaysTab(GroupModel group) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text("Settlement Overview",
            style:
            TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        SizedBox(height: 12),

        ...group.members.map((m) {
          final balance = group.balances[m.id] ?? 0;

          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(m.avatar)),
              title: Text(m.name),
              subtitle: Text(_balanceLabel(balance)),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Rs ${balance.abs().toStringAsFixed(0)}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _balanceColor(balance),
                    ),
                  ),
                  SizedBox(height: 4),
                  TrustBadge(trustScore: m.trustScore),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _trustTab(GroupModel group) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text("Trust Score",
            style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 12),

        ...group.members.map((m) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(m.avatar)),
              title: Text(m.name),
              subtitle: Text(m.trustLabel),
              trailing: TrustBadge(trustScore: m.trustScore),
            ),
          );
        }),
      ],
    );
  }

  // ---------------- SMALL WIDGET ----------------

  Widget _miniStat(
      String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        SizedBox(height: 4),
        Text(value,
            style:
            TextStyle(fontWeight: FontWeight.bold)),
        Text(title,
            style: TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }
}

/// PROVIDER
final groupByIdProvider =
FutureProvider.family<GroupModel, String>((ref, id) async {
  await Future.delayed(Duration(milliseconds: 300));
  final groups = ref.read(groupsProvider);
  return groups.firstWhere((g) => g.id == id);
});