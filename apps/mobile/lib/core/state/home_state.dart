import 'package:flutter/foundation.dart';
import '../models/home_device.dart';

class HomeState extends ChangeNotifier {
  final List<HomeDevice> _devices = [
    const HomeDevice(id: 'l1', name: 'Ceiling lights', room: 'Living room', kind: DeviceKind.light, isOnline: true, isOn: true, value: 78),
    const HomeDevice(id: 'p1', name: 'TV socket', room: 'Living room', kind: DeviceKind.plug, isOnline: true, isOn: false),
    const HomeDevice(id: 'a1', name: 'Air conditioner', room: 'Bedroom', kind: DeviceKind.climate, isOnline: true, isOn: true, value: 23),
    const HomeDevice(id: 's1', name: 'Temperature sensor', room: 'Bedroom', kind: DeviceKind.sensor, isOnline: true, value: 24),
    const HomeDevice(id: 'c1', name: 'Main curtains', room: 'Living room', kind: DeviceKind.curtain, isOnline: false),
    const HomeDevice(id: 't1', name: 'Samsung TV', room: 'Living room', kind: DeviceKind.tv, isOnline: false),
  ];

  List<HomeDevice> get devices => List.unmodifiable(_devices);
  int get onlineCount => _devices.where((d) => d.isOnline).length;
  int get activeCount => _devices.where((d) => d.isOn).length;

  void toggle(String id) {
    final index = _devices.indexWhere((d) => d.id == id);
    if (index < 0 || !_devices[index].isOnline || _devices[index].kind == DeviceKind.sensor) return;
    _devices[index] = _devices[index].copyWith(isOn: !_devices[index].isOn);
    notifyListeners();
  }
}
