import 'package:hive/hive.dart';

class Appointment {
  final String title;
  final String description;
  final String day;
  final String hour;
  final String cellKey;

  Appointment({
    required this.title,
    required this.description,
    required this.day,
    required this.hour,
    required this.cellKey,
  });
}

class AppointmentAdapter extends TypeAdapter<Appointment> {
  @override
  final int typeId = 0;

  @override
  Appointment read(BinaryReader reader) {
    return Appointment(
      title: reader.readString(),
      description: reader.readString(),
      day: reader.readString(),
      hour: reader.readString(),
      cellKey: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, Appointment obj) {
    writer.writeString(obj.title);
    writer.writeString(obj.description);
    writer.writeString(obj.day);
    writer.writeString(obj.hour);
    writer.writeString(obj.cellKey);
  }
}
