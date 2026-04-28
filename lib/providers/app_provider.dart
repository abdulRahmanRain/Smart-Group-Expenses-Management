import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user.dart';

final currentUserProvider = StateNotifierProvider<UserNotifier, UserModel>((ref) {
  return UserNotifier();
});

class UserNotifier extends StateNotifier<UserModel> {
  UserNotifier() : super(_demoUser);

  static final UserModel _demoUser = UserModel(
    id: 'me',
    name: 'You',
    avatar: '👤',
    trustScore: 92.5,
    trustLabel: 'Trusted Organizer',
    trustColor: const Color(0xFF10B981),
  );

  void updateTrustScore(double score) {
    state = state.copyWith(trustScore: score);
  }
}

extension UserModelCopyWith on UserModel {
  UserModel copyWith({
    String? id,
    String? name,
    String? avatar,
    double? trustScore,
    String? trustLabel,
    Color? trustColor,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      trustScore: trustScore ?? this.trustScore,
      trustLabel: trustLabel ?? this.trustLabel,
      trustColor: trustColor ?? this.trustColor,
    );
  }
}