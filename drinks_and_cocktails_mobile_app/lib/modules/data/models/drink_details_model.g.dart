// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drink_details_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DrinkDetailModelAdapter extends TypeAdapter<DrinkDetailModel> {
  @override
  final int typeId = 4;

  @override
  DrinkDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DrinkDetailModel(
      id: fields[0] as String,
      name: fields[1] as String,
      category: fields[2] as String,
      alcoholic: fields[3] as String,
      glass: fields[4] as String,
      instructions: fields[5] as String,
      image: fields[6] as String,
      ingredients: (fields[7] as List).cast<IngredientModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, DrinkDetailModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.alcoholic)
      ..writeByte(4)
      ..write(obj.glass)
      ..writeByte(5)
      ..write(obj.instructions)
      ..writeByte(6)
      ..write(obj.image)
      ..writeByte(7)
      ..write(obj.ingredients);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DrinkDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class IngredientModelAdapter extends TypeAdapter<IngredientModel> {
  @override
  final int typeId = 3;

  @override
  IngredientModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return IngredientModel(
      name: fields[0] as String,
      measure: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, IngredientModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.measure);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IngredientModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
