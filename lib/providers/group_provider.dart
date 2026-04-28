import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/group.dart';
import '../utils/mock_data.dart';

final groupsProvider = StateNotifierProvider<GroupsNotifier, List<GroupModel>>((ref) {
  return GroupsNotifier();
});

final currentGroupProvider = StateProvider<GroupModel?>((ref) => null);

class GroupsNotifier extends StateNotifier<List<GroupModel>> {
  GroupsNotifier() : super(demoGroups);

  void addGroup(GroupModel group) {
    state = [...state, group];
  }

  void updateGroup(String groupId, GroupModel updatedGroup) {
    state = [
      for (final group in state)
        group.id == groupId ? updatedGroup : group
    ];
  }
}