import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_provider.dart';
import '../providers/group_provider.dart';
import '../models/group.dart';
import '../models/user.dart';
import '../theme/colors.dart';

enum ExpensePermission {
  ownerOnly,
  allMembers,
}

class CreateGroupScreen extends ConsumerStatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  ConsumerState<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends ConsumerState<CreateGroupScreen> {
  final _groupNameController = TextEditingController();
  final _nameController = TextEditingController();
  final _contactController = TextEditingController();
  final _limitAmountController = TextEditingController();

  List<UserModel> invitedUsers = [];

  bool isLimitedExpense = false;

  ExpensePermission expensePermission = ExpensePermission.ownerOnly;

  // 🔥 NEW FIELD
  bool requireMemberApproval = false;

  @override
  void dispose() {
    _groupNameController.dispose();
    _nameController.dispose();
    _contactController.dispose();
    _limitAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canCreate = _groupNameController.text.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Create Group')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ================= GROUP NAME =================
            _buildTitle("Group Name"),
            const SizedBox(height: 8),

            _buildCard(
              child: TextField(
                controller: _groupNameController,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: "Enter group name",
                  prefixIcon: Icon(Icons.group),
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================= INVITE =================
            _buildTitle("Invite Members"),

            const SizedBox(height: 10),

            _buildCard(
              child: Column(
                children: [

                  TextField(
                    controller: _nameController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: "Name",
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  TextField(
                    controller: _contactController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: "Email / Phone",
                      prefixIcon: Icon(Icons.contact_mail),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(14),
                        backgroundColor: AppColors.primaryGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: (_nameController.text.trim().isNotEmpty &&
                          _contactController.text.trim().isNotEmpty)
                          ? _addMember
                          : null,
                      label: const Text("Add Member"),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            if (invitedUsers.isNotEmpty)
              Wrap(
                spacing: 8,
                children: invitedUsers.map((user) {
                  return Chip(
                    avatar: CircleAvatar(child: Text(user.avatar)),
                    label: Text(user.name),
                    onDeleted: () {
                      setState(() => invitedUsers.remove(user));
                    },
                  );
                }).toList(),
              ),

            const SizedBox(height: 20),

            // ================= EXPENSE LIMIT =================
            _buildTitle("Expense Limit"),

            _buildCard(
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text("Limited Expense"),
                subtitle: const Text("Set maximum spending limit"),
                value: isLimitedExpense,
                onChanged: (val) {
                  setState(() => isLimitedExpense = val);
                },
              ),
            ),

            if (isLimitedExpense)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: _buildCard(
                  child: TextField(
                    controller: _limitAmountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Max Expense Amount",
                      prefixIcon: Icon(Icons.attach_money),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // ================= EXPENSE PERMISSION =================
            _buildTitle("Who can add expenses?"),

            _buildCard(
              child: Column(
                children: [
                  RadioListTile<ExpensePermission>(
                    title: const Text("Only Group Owner"),
                    value: ExpensePermission.ownerOnly,
                    groupValue: expensePermission,
                    onChanged: (val) {
                      setState(() => expensePermission = val!);
                    },
                  ),
                  RadioListTile<ExpensePermission>(
                    title: const Text("All Members"),
                    value: ExpensePermission.allMembers,
                    groupValue: expensePermission,
                    onChanged: (val) {
                      setState(() => expensePermission = val!);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ================= NEW FIELD =================
            _buildTitle("Expense Approval"),

            _buildCard(
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text("Require approval from all members"),
                subtitle: const Text(
                  "Expenses must be approved by everyone before adding",
                ),
                value: requireMemberApproval,
                onChanged: (val) {
                  setState(() => requireMemberApproval = val);
                },
              ),
            ),

            const SizedBox(height: 30),

            // ================= CREATE BUTTON =================
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: AppColors.primaryGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: canCreate ? _createGroup : null,
                child: const Text("Create Group"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= ADD MEMBER =================
  void _addMember() {
    final name = _nameController.text.trim();
    final contact = _contactController.text.trim();

    if (name.isEmpty || contact.isEmpty) return;

    final user = UserModel(
      id: contact.toLowerCase().replaceAll(' ', ''),
      name: name,
      avatar: name[0].toUpperCase(),
      trustScore: 80,
      trustLabel: "Invited",
      trustColor: Colors.orange,
    );

    setState(() {
      invitedUsers.add(user);
      _nameController.clear();
      _contactController.clear();
    });
  }

  // ================= CREATE GROUP =================
  void _createGroup() {
    final currentUser = ref.read(currentUserProvider);

    final members = [currentUser, ...invitedUsers];

    final group = GroupModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _groupNameController.text.trim(),
      category: GroupCategory.custom,
      members: members,
      balances: {
        for (final m in members) m.id: 0.0,
      },
      createdAt: DateTime.now(),
    );

    ref.read(groupsProvider.notifier).addGroup(group);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Group "${group.name}" created')),
    );

    Navigator.pop(context);
  }

  // ================= UI HELPERS =================
  Widget _buildTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey),
        color: Colors.white,
      ),
      child: child,
    );
  }
}