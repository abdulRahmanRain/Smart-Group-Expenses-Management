import 'dart:ui';

import '../models/group.dart';
import '../models/expense.dart';
import '../models/user.dart';

final demoGroups = [
  GroupModel(
    id: '1',
    name: 'Pokhara Trip',
    category: GroupCategory.trip,
    members: [
      UserModel(id: 'me', name: 'You', avatar: '👤', trustScore: 92.5, trustLabel: 'Trusted', trustColor: const Color(0xFF10B981)),
      UserModel(id: '2', name: 'Alex', avatar: '🧑', trustScore: 88.0, trustLabel: 'On-Time', trustColor: const Color(0xFFF59E0B)),
      UserModel(id: '3', name: 'Priya', avatar: '👩', trustScore: 95.0, trustLabel: 'Trusted', trustColor: const Color(0xFF10B981)),
      UserModel(id: '4', name: 'Ravi', avatar: '🧔', trustScore: 78.0, trustLabel: 'Late', trustColor: const Color(0xFFEF4444)),
    ],
    balances: {'me': 3000, '2': -2000, '3': -500, '4': -500},
    createdAt: DateTime.now().subtract(Duration(days: 3)),
  ),
  GroupModel(
    id: '2',
    name: 'Flat Rent',
    category: GroupCategory.rent,
    members: [
      UserModel(id: 'me', name: 'You', avatar: '👤', trustScore: 92.5, trustLabel: 'Trusted', trustColor: Color(0xFF10B981)),
      UserModel(id: '5', name: 'Sita', avatar: '👩', trustScore: 90.0, trustLabel: 'Trusted', trustColor: Color(0xFF10B981)),
      UserModel(id: '6', name: 'Raj', avatar: '🧑', trustScore: 85.0, trustLabel: 'On-Time', trustColor: Color(0xFFF59E0B)),
    ],
    balances: {'me': 0, '5': 0, '6': 0},
    createdAt: DateTime.now().subtract(const Duration(days: 30)),
  ),
];

final demoExpenses = [
  ExpenseModel(
    id: '1',
    groupId: '1',
    amount: 8000,
    merchant: 'Hotel Barahi',
    date: DateTime.now().subtract(const Duration(hours: 2)),
    type: ExpenseType.travel,
    status: ExpenseStatus.locked,
    createdBy: UserModel(id: 'me', name: 'You', avatar: '👤', trustScore: 92.5, trustLabel: 'Trusted', trustColor: Color(0xFF10B981)),
    splits: {'me': 2000, '2': 2000, '3': 2000, '4': 2000},
    createdAt: DateTime.now().subtract(const Duration(hours: 2)),
  ),
];