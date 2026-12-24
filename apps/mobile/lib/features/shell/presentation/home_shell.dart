import 'package:flutter/material.dart';
import '../../dashboard/presentation/dashboard_page.dart';
import '../../devices/presentation/devices_page.dart';
import '../../automations/presentation/automations_page.dart';
import '../../assistant/presentation/assistant_page.dart';
import '../../profile/presentation/profile_page.dart';
import '../../more/presentation/more_pages_page.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int selected = 0;
  final pages = const [
    DashboardPage(),
    DevicesPage(),
    AutomationsPage(),
    AssistantPage(),
    ProfilePage(),
    MorePagesPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: selected, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (value) => setState(() => selected = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.devices_other_rounded), label: 'Devices'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_motion), label: 'Routines'),
          NavigationDestination(icon: Icon(Icons.graphic_eq_rounded), label: 'AI'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
          NavigationDestination(icon: Icon(Icons.apps_rounded), label: 'More'),
        ],
      ),
    );
  }
}
