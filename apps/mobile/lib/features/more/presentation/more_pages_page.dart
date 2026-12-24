import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../hubs/presentation/home_assistant_setup_page.dart';

class MorePagesPage extends StatelessWidget {
  const MorePagesPage({super.key});

  static const _pages = <_PageInfo>[
    _PageInfo('Add a device', 'Connect a new smart device to your home.', Icons.add_circle_outline, 'Device onboarding will guide you through Wi-Fi, Bluetooth, Matter and hub-based pairing. Pairing is not enabled on this demo build.'),
    _PageInfo('Device details', 'Status, controls and device information.', Icons.tune, 'View connection status, room assignment, capabilities, firmware and recent commands for a selected device.'),
    _PageInfo('Rooms', 'Organize devices by room.', Icons.meeting_room_outlined, 'Create rooms, change room names and organize your home devices into spaces.'),
    _PageInfo('Room details', 'Everything inside a selected room.', Icons.weekend_outlined, 'A room view groups lights, plugs, climate devices and sensors in one place.'),
    _PageInfo('Home setup', 'Set up your home profile.', Icons.home_work_outlined, 'Configure your home name, timezone, address label and preferred operating mode.'),
    _PageInfo('Home members', 'People who can access your home.', Icons.people_outline, 'Review household members, their roles and access permissions.'),
    _PageInfo('Invite a member', 'Share access safely.', Icons.person_add_alt_1, 'Invite a trusted person and assign an owner, admin, member or viewer role. Invitations require backend authentication.'),
    _PageInfo('Hub management', 'Manage your MDE Home hub.', Icons.hub_outlined, 'Review paired hubs, local network status, software version and connectivity.'),
    _PageInfo('Hub details', 'Hub health and diagnostics.', Icons.router_outlined, 'Inspect hub uptime, network details, connected protocols and diagnostic events.'),
    _PageInfo('Energy dashboard', 'Understand your home energy use.', Icons.bolt_outlined, 'See energy consumption summaries and estimated costs when compatible meters are connected.'),
    _PageInfo('Energy history', 'Review energy trends over time.', Icons.show_chart, 'Explore daily, weekly and monthly consumption history. Meter integration is not active yet.'),
    _PageInfo('Device marketplace', 'Discover compatible devices.', Icons.storefront_outlined, 'Browse supported device categories and compatibility information. No purchases are enabled in this build.'),
    _PageInfo('Product details', 'Compatibility before you buy.', Icons.devices_other_outlined, 'Review device protocols, requirements, supported features and setup instructions.'),
    _PageInfo('Subscription plans', 'Manage your MDE Home plan.', Icons.workspace_premium_outlined, 'Compare plan limits and features. Billing and subscription changes are not connected yet.'),
    _PageInfo('Notifications', 'Important updates from your home.', Icons.notifications_none, 'Device offline alerts, automation activity, security events and system updates will appear here.'),
    _PageInfo('Notification preferences', 'Choose what alerts you receive.', Icons.notifications_active_outlined, 'Configure device, security, automation and energy alert preferences.'),
    _PageInfo('Privacy & security', 'Protect your home and account.', Icons.shield_outlined, 'Review account security, active sessions, access permissions and data controls.'),
    _PageInfo('Language', 'Choose your app language.', Icons.language, 'Arabic and English localization are planned. This preview currently displays English labels.'),
    _PageInfo('Appearance', 'Personalize the app display.', Icons.palette_outlined, 'Light and dark appearance settings will be available with the theme preferences.'),
    _PageInfo('Help & support', 'Get help with MDE Home.', Icons.help_outline, 'Find setup guides, troubleshooting steps and ways to contact support.'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: ListView(
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 28),
      children: [
        const Text('Explore MDE Home', style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
        const SizedBox(height: 7),
        const Text('20 additional screens for managing your smart home.', style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 18),
        ..._pages.asMap().entries.map((entry) => Card(
          margin: const EdgeInsets.only(bottom: 9),
          child: ListTile(
            leading: CircleAvatar(child: Icon(entry.value.icon)),
            title: Text(entry.value.title, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(entry.value.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => entry.value.title == 'Hub management'
                  ? const HomeAssistantSetupPage()
                  : _FeaturePage(info: entry.value, number: entry.key + 6),
            )),
          ),
        )),
        const SizedBox(height: 10),
        const Text('Preview screens: live device pairing, billing, hub diagnostics and account security need their backend integrations before they can perform real actions.', style: TextStyle(color: Colors.black54, fontSize: 12, height: 1.4)),
      ],
    )),
  );
}

class _PageInfo {
  const _PageInfo(this.title, this.subtitle, this.icon, this.description);
  final String title;
  final String subtitle;
  final IconData icon;
  final String description;
}

class _FeaturePage extends StatelessWidget {
  const _FeaturePage({required this.info, required this.number});
  final _PageInfo info;
  final int number;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(info.title)),
    body: ListView(padding: const EdgeInsets.all(22), children: [
      Container(
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(colors: [Color(0xFFEAF2FF), Color(0xFFF7FAFF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Icon(info.icon, size: 62, color: AppTheme.navy),
      ),
      const SizedBox(height: 24),
      Text('SCREEN ${number.toString().padLeft(2, '0')} / 25', style: const TextStyle(color: Color(0xFF55C6B2), letterSpacing: 1.5, fontSize: 11, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Text(info.title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Text(info.description, style: const TextStyle(color: Colors.black87, height: 1.55)),
      const SizedBox(height: 24),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFFFFFFFF), borderRadius: BorderRadius.circular(16)),
        child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.info_outline, color: Color(0xFF55C6B2)),
          SizedBox(width: 10),
          Expanded(child: Text('This screen is part of the mobile navigation preview. Features that need hardware, billing or account services will be activated after their integrations are implemented.', style: TextStyle(color: Colors.black87, height: 1.4))),
        ]),
      ),
    ]),
  );
}
