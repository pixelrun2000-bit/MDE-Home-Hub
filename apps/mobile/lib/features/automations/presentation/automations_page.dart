import 'package:flutter/material.dart';

class AutomationsPage extends StatelessWidget {
  const AutomationsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Routines', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    const Text('Make your home work around your day.', style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 24),
    _Routine(icon: Icons.wb_sunny_outlined, title: 'Good morning', detail: 'Turn on lights and open curtains', enabled: true),
    _Routine(icon: Icons.nightlight_round, title: 'Good night', detail: 'Turn off selected lights', enabled: false),
    _Routine(icon: Icons.directions_walk_rounded, title: 'Away mode', detail: 'A safe starting point for an away scene', enabled: false),
    const SizedBox(height: 18),
    OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.add), label: const Text('Create routine')),
    const SizedBox(height: 12),
    const Text('Demo routines only. Automation execution will be connected after the device command engine is implemented.', style: TextStyle(color: Colors.black54, fontSize: 12)),
  ]);
}

class _Routine extends StatelessWidget {
  const _Routine({required this.icon, required this.title, required this.detail, required this.enabled});
  final IconData icon; final String title; final String detail; final bool enabled;
  @override
  Widget build(BuildContext context) => Card(child: SwitchListTile(
    value: enabled, onChanged: null, secondary: CircleAvatar(child: Icon(icon)),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
    subtitle: Text(detail),
  ));
}
