import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_profile.g.dart';

@JsonSerializable()
@HiveType(typeId: 0)
class UserProfile extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String destination;

  @HiveField(2)
  final String homeCurrency;

  @HiveField(3)
  final double exchangeRate;

  @HiveField(4)
  final int xp;

  @HiveField(5)
  final int level;

  @HiveField(6)
  final List<String> completedQuests;

  @HiveField(7)
  final bool onboardingCompleted;

  UserProfile({
    required this.name,
    required this.destination,
    required this.homeCurrency,
    required this.exchangeRate,
    this.xp = 0,
    this.level = 1,
    this.completedQuests = const [],
    this.onboardingCompleted = false,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) => _$UserProfileFromJson(json);
  Map<String, dynamic> toJson() => _$UserProfileToJson(this);

  UserProfile copyWith({
    String? name,
    String? destination,
    String? homeCurrency,
    double? exchangeRate,
    int? xp,
    int? level,
    List<String>? completedQuests,
    bool? onboardingCompleted,
  }) {
    return UserProfile(
      name: name ?? this.name,
      destination: destination ?? this.destination,
      homeCurrency: homeCurrency ?? this.homeCurrency,
      exchangeRate: exchangeRate ?? this.exchangeRate,
      xp: xp ?? this.xp,
      level: level ?? this.level,
      completedQuests: completedQuests ?? this.completedQuests,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }
}
