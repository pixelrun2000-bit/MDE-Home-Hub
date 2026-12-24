import 'package:flutter/foundation.dart';
import '../models/home_device.dart';
import '../network/mde_home_api.dart';

class HomeState extends ChangeNotifier {
  HomeState({MdeHomeApi? api}) : _api = api ?? MdeHomeApi() {
    refresh();
  }

  final MdeHomeApi _api;
  List<HomeDevice> _devices = [];
  bool isLoading = true;
  bool isConnected = false;
  bool isSimulated = true;
  String? connectionError;
  bool _disposed = false;

  List<HomeDevice> get devices => List.unmodifiable(_devices);
  int get onlineCount => _devices.where((d) => d.isOnline).length;
  int get activeCount => _devices.where((d) => d.isOn).length;

  Future<void> refresh() async {
    isLoading = true;
    connectionError = null;
    notifyListeners();
    try {
      final records = await _api.getDevices();
      _devices = records.map(_fromApi).toList();
      isConnected = true;
      isSimulated = true; // The current backend explicitly reports simulation mode.
    } catch (error) {
      isConnected = false;
      connectionError = error.toString();
    } finally {
      isLoading = false;
      if (!_disposed) notifyListeners();
    }
  }

  HomeDevice _fromApi(Map<String, dynamic> json) {
    final state = (json['state'] as Map?)?.cast<String, dynamic>() ?? {};
    final rawKind = json['kind']?.toString() ?? 'plug';
    final kind = switch (rawKind) {
      'light' => DeviceKind.light,
      'plug' => DeviceKind.plug,
      'climate' => DeviceKind.climate,
      'tv' => DeviceKind.tv,
      'sensor' => DeviceKind.sensor,
      'curtain' => DeviceKind.curtain,
      _ => DeviceKind.plug,
    };
    final rawValue = state['brightness'] ?? state['targetTemperature'];
    return HomeDevice(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Device',
      room: json['room']?.toString() ?? 'Unassigned',
      kind: kind,
      isOnline: json['online'] == true,
      isOn: state['on'] == true,
      value: rawValue is num ? rawValue.round() : null,
    );
  }

  Future<void> toggle(String id) async {
    final index = _devices.indexWhere((d) => d.id == id);
    if (index < 0) return;
    final device = _devices[index];
    if (!device.isOnline || device.kind == DeviceKind.sensor) return;
    try {
      await _api.setSwitch(id, !device.isOn);
      await refresh();
    } catch (error) {
      connectionError = error.toString();
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _api.close();
    super.dispose();
  }
}
