import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Profile', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
    const SizedBox(height: 20),
    const CircleAvatar(radius: 34, child: Icon(Icons.person_outline, size: 34)),
    const SizedBox(height: 10),
    const Center(child: Text('Home owner', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
    const Center(child: Text('MDE Home · Local demo', style: TextStyle(color: Colors.white60))),
    const SizedBox(height: 24),
    const _Setting(icon: Icons.home_work_outlined, title: 'My home'),
    const _Setting(icon: Icons.people_outline, title: 'Members and access'),
    const _Setting(icon: Icons.hub_outlined, title: 'Hub connection'),
    const _Setting(icon: Icons.notifications_outlined, title: 'Notifications'),
    const _Setting(icon: Icons.security_outlined, title: 'Security and privacy'),
    const _Setting(icon: Icons.settings_outlined, title: 'App settings'),
    const SizedBox(height: 18),
    const Text('MDE HOME  •  BUILD 0.1.0', textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 10, letterSpacing: 1.2)),
  ]);
}

class _Setting extends StatelessWidget {
  const _Setting({required this.icon, required this.title});
  final IconData icon; final String title;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(leading: Icon(icon), title: Text(title), trailing: const Icon(Icons.chevron_right)));
}
