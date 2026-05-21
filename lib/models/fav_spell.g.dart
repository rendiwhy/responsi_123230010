// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fav_spell.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FavSpellAdapter extends TypeAdapter<FavSpell> {
  @override
  final int typeId = 0;

  @override
  FavSpell read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FavSpell(
      username: fields[0] as String,
      spell: fields[1] as String,
      use: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, FavSpell obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.username)
      ..writeByte(1)
      ..write(obj.spell)
      ..writeByte(2)
      ..write(obj.use);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavSpellAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
