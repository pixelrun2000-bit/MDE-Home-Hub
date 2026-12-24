import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/state/home_state.dart';
import '../../../shared/widgets/device_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeState>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(children: [
          Container(width: 42, height: 42, decoration: BoxDecoration(color: AppTheme.blue.withValues(alpha: .16), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.home_rounded, color: AppTheme.blue)),
          const SizedBox(width: 12),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('MDE HOME', style: TextStyle(fontSize: 12, letterSpacing: 2, color: Colors.white60, fontWeight: FontWeight.w700)),
            Text('Good evening', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700)),
          ])),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
        ]),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: const LinearGradient(colors: [Color(0xFF1D4775), Color(0xFF123052)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('YOUR HOME', style: TextStyle(color: Colors.white70, letterSpacing: 1.5, fontSize: 11, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Everything,\nunder control.', style: TextStyle(fontSize: 27, height: 1.12, fontWeight: FontWeight.w700)),
            const SizedBox(height: 18),
            Row(children: [
              _Metric(icon: Icons.wifi_rounded, value: '${state.onlineCount}', label: 'Online'),
              const SizedBox(width: 22),
              _Metric(icon: Icons.power_settings_new_rounded, value: '${state.activeCount}', label: 'Active'),
              const Spacer(),
              const Icon(Icons.home_work_outlined, size: 34, color: Colors.white70),
            ]),
          ]),
        ),
        const SizedBox(height: 26),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('Quick access', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          Text('DEMO DATA', style: TextStyle(fontSize: 10, color: Colors.amber.shade300, letterSpacing: 1.2, fontWeight: FontWeight.bold)),
        ]),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.22,
          children: state.devices.take(4).map((device) => DeviceCard(device: device, onToggle: () => state.toggle(device.id))).toList(),
        ),
        const SizedBox(height: 20),
        const Text('Your spaces', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        const _RoomTile(name: 'Living room', detail: '4 devices', icon: Icons.weekend_rounded),
        const SizedBox(height: 10),
        const _RoomTile(name: 'Bedroom', detail: '2 devices', icon: Icons.bed_rounded),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.icon, required this.value, required this.label});
  final IconData icon; final String value; final String label;
  @override
  Widget build(BuildContext context) => Row(children: [
    Icon(icon, size: 17, color: Colors.white70), const SizedBox(width: 6),
    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      Text(label, style: const TextStyle(fontSize: 11, color: Colors.white70)),
    ]),
  ]);
}

class _RoomTile extends StatelessWidget {
  const _RoomTile({required this.name, required this.detail, required this.icon});
  final String name; final String detail; final IconData icon;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(
    leading: CircleAvatar(backgroundColor: AppTheme.blue.withValues(alpha: .15), child: Icon(icon, color: AppTheme.blue)),
    title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
    subtitle: Text(detail), trailing: const Icon(Icons.chevron_right_rounded),
  ));
}
