// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ExpenseAdapter extends TypeAdapter<Expense> {
  @override
  final int typeId = 1;

  @override
  Expense read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Expense(
      id: fields[0] as String,
      amountLocal: fields[1] as double,
      amountHome: fields[2] as double,
      category: fields[3] as String,
      timestamp: fields[4] as DateTime,
      description: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Expense obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.amountLocal)
      ..writeByte(2)
      ..write(obj.amountHome)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.timestamp)
      ..writeByte(5)
      ..write(obj.description);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExpenseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Expense _$ExpenseFromJson(Map<String, dynamic> json) => Expense(
      id: json['id'] as String,
      amountLocal: (json['amountLocal'] as num).toDouble(),
      amountHome: (json['amountHome'] as num).toDouble(),
      category: json['category'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      description: json['description'] as String,
    );

Map<String, dynamic> _$ExpenseToJson(Expense instance) => <String, dynamic>{
      'id': instance.id,
      'amountLocal': instance.amountLocal,
      'amountHome': instance.amountHome,
      'category': instance.category,
      'timestamp': instance.timestamp.toIso8601String(),
      'description': instance.description,
    };
