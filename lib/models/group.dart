import 'expense.dart';
import 'user.dart';

enum GroupCategory { trip, rent, dining, shopping, subscription, custom }
enum SplitMode { equal, percentage, itemized, custom }

class GroupModel {
  final String id;
  final String name;
  final GroupCategory category;
  final SplitMode splitMode;
  final List<UserModel> members;
  final List<UserModel> admins;
  final List<ExpenseModel> expenses;
  final Map<String, double> balances;
  final DateTime createdAt;
  final String image;

  GroupModel({
    required this.id,
    required this.name,
    required this.category,
    this.splitMode = SplitMode.equal,
    required this.members,
    this.admins = const [],
    this.expenses = const [],
    required this.balances,
    required this.createdAt,
    this.image = '',
  });

  double get totalOwedToMe => balances.values
      .where((balance) => balance > 0)
      .fold(0.0, (sum, balance) => sum + balance);

  double get totalIOwe => balances.values
      .where((balance) => balance < 0)
      .fold(0.0, (sum, balance) => sum - balance.abs());

  String get categoryIcon {
    switch (category) {
      case GroupCategory.trip:
        return '🏔️';
      case GroupCategory.rent:
        return '🏠';
      case GroupCategory.dining:
        return '🍽️';
      case GroupCategory.shopping:
        return '🛒';
      case GroupCategory.subscription:
        return '📺';
      case GroupCategory.custom:
        return '⚙️';
    }
  }
}