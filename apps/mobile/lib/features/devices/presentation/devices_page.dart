import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/models/home_device.dart';
import '../../../core/state/home_state.dart';
import '../../../shared/widgets/device_card.dart';

class DevicesPage extends StatelessWidget {
  const DevicesPage({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeState>();
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Devices', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      const Text('All the devices in your home', style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 20),
      Wrap(spacing: 10, runSpacing: 10, children: [
        for (final kind in DeviceKind.values)
          Chip(label: Text(kind.name.toUpperCase()), visualDensity: VisualDensity.compact),
      ]),
      const SizedBox(height: 12),
      GridView.count(crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.22,
        children: state.devices.map((d) => DeviceCard(device: d, onToggle: () => state.toggle(d.id))).toList()),
    ]);
  }
}
