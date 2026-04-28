import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../providers/group_provider.dart';
import '../models/group.dart';
import '../theme/colors.dart';
import '../utils/constants.dart';
import '../widgets/group_card.dart';
import 'create_group_screen.dart';

class GroupsScreen extends ConsumerWidget {
  const GroupsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groups = ref.watch(groupsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groups'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearch(context),
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilter(context),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CreateGroupScreen()),
        ),
        icon: const Icon(Icons.group_add),
        label: const Text('New Group'),
        backgroundColor: AppColors.primaryGreen,
      ),

      body: groups.isEmpty
          ? _buildEmptyState(context)
          : RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(milliseconds: 500));
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ================= HEADER SUMMARY =================
            Card(
              elevation: 2,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(
                    color: Colors.grey,
                    width: 1,
                  )
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Active Groups",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Chip(
                      label: Text("${groups.length}"),
                      backgroundColor:
                      AppColors.primaryGreen.withOpacity(0.15),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ================= GROUP LIST =================
            ...groups.asMap().entries.map((entry) {
              final index = entry.key;
              final group = entry.value;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GroupCard(group: group)
                    .animate()
                    .fadeIn(delay: (index * 100).ms)
                    .slideX(begin: 0.2),
              );
            }),
          ],
        ),
      ),
    );
  }

  // ================= EMPTY STATE =================
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.group_off,
                  size: 70,
                  color: Colors.grey.shade400,
                ),
                const SizedBox(height: 16),

                Text(
                  "No Groups Yet",
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                const SizedBox(height: 8),

                Text(
                  "Create your first group and start splitting expenses smartly",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade600),
                ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CreateGroupScreen(),
                    ),
                  ),
                  icon: const Icon(Icons.add),
                  label: const Text("Create Group"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= SEARCH =================
  void _showSearch(BuildContext context) {
    showSearch(
      context: context,
      delegate: GroupSearchDelegate(),
    );
  }

  // ================= FILTER =================
  void _showFilter(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Filter coming soon! 👀')),
    );
  }
}

class GroupSearchDelegate extends SearchDelegate<String> {
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, ''),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: const Icon(Icons.group),
          title: const Text('Trip to Pokhara'),
          subtitle: const Text('4 members'),
          onTap: () => close(context, query),
        ),
      ],
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: const Icon(Icons.search),
          title: Text('Search "$query"'),
          onTap: () => showResults(context),
        ),
      ],
    );
  }
}