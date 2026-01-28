// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserProfileAdapter extends TypeAdapter<UserProfile> {
  @override
  final int typeId = 0;

  @override
  UserProfile read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfile(
      name: fields[0] as String,
      destination: fields[1] as String,
      homeCurrency: fields[2] as String,
      exchangeRate: fields[3] as double,
      xp: fields[4] as int,
      level: fields[5] as int,
      completedQuests: (fields[6] as List).cast<String>(),
      onboardingCompleted: fields[7] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, UserProfile obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.destination)
      ..writeByte(2)
      ..write(obj.homeCurrency)
      ..writeByte(3)
      ..write(obj.exchangeRate)
      ..writeByte(4)
      ..write(obj.xp)
      ..writeByte(5)
      ..write(obj.level)
      ..writeByte(6)
      ..write(obj.completedQuests)
      ..writeByte(7)
      ..write(obj.onboardingCompleted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => UserProfile(
      name: json['name'] as String,
      destination: json['destination'] as String,
      homeCurrency: json['homeCurrency'] as String,
      exchangeRate: (json['exchangeRate'] as num).toDouble(),
      xp: (json['xp'] as num?)?.toInt() ?? 0,
      level: (json['level'] as num?)?.toInt() ?? 1,
      completedQuests: (json['completedQuests'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      onboardingCompleted: json['onboardingCompleted'] as bool? ?? false,
    );

Map<String, dynamic> _$UserProfileToJson(UserProfile instance) =>
    <String, dynamic>{
      'name': instance.name,
      'destination': instance.destination,
      'homeCurrency': instance.homeCurrency,
      'exchangeRate': instance.exchangeRate,
      'xp': instance.xp,
      'level': instance.level,
      'completedQuests': instance.completedQuests,
      'onboardingCompleted': instance.onboardingCompleted,
    };
