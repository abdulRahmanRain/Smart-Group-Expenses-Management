import 'user.dart';

enum ExpenseStatus { pending, approved, disputed, locked }
enum ExpenseType { food, travel, rent, shopping, subscription, custom }

class ExpenseModel {
  final String id;
  final String groupId;
  final double amount;
  final String merchant;
  final DateTime date;
  final ExpenseType type;
  final ExpenseStatus status;
  final UserModel createdBy;
  final Map<String, double> splits;
  final String? receiptImage;
  final List<String> approvals;
  final List<String> disputes;
  final DateTime createdAt;

  ExpenseModel({
    required this.id,
    required this.groupId,
    required this.amount,
    required this.merchant,
    required this.date,
    required this.type,
    this.status = ExpenseStatus.pending,
    required this.createdBy,
    required this.splits,
    this.receiptImage,
    this.approvals = const [],
    this.disputes = const [],
    required this.createdAt,
  });

  bool get isApproved => status == ExpenseStatus.approved || status == ExpenseStatus.locked;
  bool get hasDisputes => disputes.isNotEmpty;
  double get myShare => splits['me'] ?? 0.0;
}