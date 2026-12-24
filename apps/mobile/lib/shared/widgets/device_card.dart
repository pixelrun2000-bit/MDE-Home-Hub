import 'package:flutter/material.dart';
import '../../core/models/home_device.dart';
import '../../core/theme/app_theme.dart';

class DeviceCard extends StatelessWidget {
  const DeviceCard({super.key, required this.device, required this.onToggle});
  final HomeDevice device;
  final VoidCallback onToggle;

  IconData get icon => switch (device.kind) {
    DeviceKind.light => Icons.lightbulb_outline_rounded,
    DeviceKind.plug => Icons.power_rounded,
    DeviceKind.climate => Icons.ac_unit_rounded,
    DeviceKind.tv => Icons.tv_rounded,
    DeviceKind.sensor => Icons.thermostat_rounded,
    DeviceKind.curtain => Icons.blinds_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final active = device.isOn;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onToggle,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(icon, color: active ? AppTheme.blue : Colors.black54, size: 22),
              const Spacer(),
              Container(width: 7, height: 7, decoration: BoxDecoration(shape: BoxShape.circle, color: device.isOnline ? Colors.green : Colors.black26)),
            ]),
            const Spacer(),
            Text(device.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 3),
            Text(device.isOnline ? (active ? 'On' : 'Off') : 'Offline', style: TextStyle(fontSize: 12, color: device.isOnline ? Colors.black54 : Colors.orangeAccent)),
          ]),
        ),
      ),
    );
  }
}
