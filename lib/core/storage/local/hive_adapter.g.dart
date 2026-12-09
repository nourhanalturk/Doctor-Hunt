part of 'hive_adapter.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class HomeModelAdapter extends TypeAdapter<HomeModel> {
  @override
  final typeId = 0;

  @override
  HomeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HomeModel(
      id: (fields[0] as num).toInt(),
      createdAt: fields[1] as DateTime,
      section: fields[2] as SectionType,
      name: fields[3] as String?,
      image: fields[4] as String?,
      isLive: fields[5] as bool?,
      specialty: fields[6] as String?,
      rating: (fields[7] as num?)?.toDouble(),
      coastPerHour: (fields[8] as num?)?.toDouble(),
      hasSupportedConsultations: (fields[9] as bool?) ?? false,
    );
  }

  @override
  void write(BinaryWriter writer, HomeModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.createdAt)
      ..writeByte(2)
      ..write(obj.section)
      ..writeByte(3)
      ..write(obj.name)
      ..writeByte(4)
      ..write(obj.image)
      ..writeByte(5)
      ..write(obj.isLive)
      ..writeByte(6)
      ..write(obj.specialty)
      ..writeByte(7)
      ..write(obj.rating)
      ..writeByte(8)
      ..write(obj.coastPerHour)
      ..writeByte(9)
      ..write(obj.hasSupportedConsultations);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HomeModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SectionTypeAdapter extends TypeAdapter<SectionType> {
  @override
  final typeId = 1;

  @override
  SectionType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SectionType.live_doctors;
      case 1:
        return SectionType.popular_doctors;
      case 2:
        return SectionType.featured_doctors;
      case 3:
        return SectionType.unknown;
      default:
        return SectionType.live_doctors;
    }
  }

  @override
  void write(BinaryWriter writer, SectionType obj) {
    switch (obj) {
      case SectionType.live_doctors:
        writer.writeByte(0);
      case SectionType.popular_doctors:
        writer.writeByte(1);
      case SectionType.featured_doctors:
        writer.writeByte(2);
      case SectionType.unknown:
        writer.writeByte(3);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SectionTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
