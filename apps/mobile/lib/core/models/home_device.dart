enum DeviceKind { light, plug, climate, tv, sensor, curtain }

class HomeDevice {
  const HomeDevice({
    required this.id,
    required this.name,
    required this.room,
    required this.kind,
    required this.isOnline,
    this.isOn = false,
    this.value,
  });

  final String id;
  final String name;
  final String room;
  final DeviceKind kind;
  final bool isOnline;
  final bool isOn;
  final int? value;

  HomeDevice copyWith({bool? isOn, int? value}) => HomeDevice(
        id: id,
        name: name,
        room: room,
        kind: kind,
        isOnline: isOnline,
        isOn: isOn ?? this.isOn,
        value: value ?? this.value,
      );
}
