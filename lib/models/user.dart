import 'dart:ui';

class UserModel {
  final String id;
  final String name;
  final String avatar;
  final double trustScore;
  final String trustLabel;
  final Color trustColor;

  UserModel({
    required this.id,
    required this.name,
    required this.avatar,
    required this.trustScore,
    required this.trustLabel,
    required this.trustColor,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'],
    name: json['name'],
    avatar: json['avatar'],
    trustScore: json['trustScore'].toDouble(),
    trustLabel: json['trustLabel'],
    trustColor: Color(json['trustColor']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'avatar': avatar,
    'trustScore': trustScore,
    'trustLabel': trustLabel,
    'trustColor': trustColor.value,
  };
}