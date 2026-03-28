part of 'hall_model.dart';

class HallModelAdapter extends TypeAdapter<HallModel> {
  @override
  final int typeId = 1;

  @override
  HallModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HallModel(
      id: fields[0] as String,
      name: fields[1] as String,
      imagePath: fields[2] as String,
      rating: fields[3] as double,
      date: fields[4] as String,
      time: fields[5] as String,
      location: fields[6] as String,
      price: fields[7] as double,
      isBooked: fields[8] as bool,
      category: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, HallModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.imagePath)
      ..writeByte(3)
      ..write(obj.rating)
      ..writeByte(4)
      ..write(obj.date)
      ..writeByte(5)
      ..write(obj.time)
      ..writeByte(6)
      ..write(obj.location)
      ..writeByte(7)
      ..write(obj.price)
      ..writeByte(8)
      ..write(obj.isBooked)
      ..writeByte(9)
      ..write(obj.category);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HallModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
