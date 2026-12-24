import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/integrations/home_assistant_client.dart';

class HomeAssistantSetupPage extends StatefulWidget {
  const HomeAssistantSetupPage({super.key});

  @override
  State<HomeAssistantSetupPage> createState() => _HomeAssistantSetupPageState();
}

class _HomeAssistantSetupPageState extends State<HomeAssistantSetupPage> {
  static const _storage = FlutterSecureStorage();
  static const _urlKey = 'ha_base_url';
  static const _tokenKey = 'ha_access_token';
  final _urlController = TextEditingController();
  final _tokenController = TextEditingController();
  final _client = HomeAssistantClient();
  bool _busy = false;
  bool _hasSavedConnection = false;
  String? _message;
  bool _success = false;

  @override
  void initState() {
    super.initState();
    _loadSaved();
  }

  Future<void> _loadSaved() async {
    final url = await _storage.read(key: _urlKey);
    final token = await _storage.read(key: _tokenKey);
    if (!mounted) return;
    setState(() {
      _urlController.text = url ?? '';
      _hasSavedConnection = (token ?? '').isNotEmpty;
    });
  }

  Future<void> _testAndSave() async {
    FocusScope.of(context).unfocus();
    setState(() { _busy = true; _message = null; });
    try {
      final url = _urlController.text.trim();
      final token = _tokenController.text.trim().isNotEmpty
          ? _tokenController.text.trim()
          : await _storage.read(key: _tokenKey) ?? '';
      await _client.verify(url, token);
      await _storage.write(key: _urlKey, value: HomeAssistantClient.normalizeBaseUrl(url).toString());
      await _storage.write(key: _tokenKey, value: token);
      if (!mounted) return;
      setState(() {
        _hasSavedConnection = true;
        _tokenController.clear();
        _success = true;
        _message = 'Connected successfully. Hub URL and token are stored securely on this device.';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() { _success = false; _message = error.toString().replaceFirst('Exception: ', ''); });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _disconnect() async {
    await _storage.delete(key: _urlKey);
    await _storage.delete(key: _tokenKey);
    if (!mounted) return;
    setState(() {
      _urlController.clear();
      _tokenController.clear();
      _hasSavedConnection = false;
      _message = 'Saved Home Assistant connection removed from this device.';
      _success = true;
    });
  }

  @override
  void dispose() {
    _urlController.dispose();
    _tokenController.dispose();
    _client.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Connect Home Assistant')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: const Color(0xFFEAF2FF), borderRadius: BorderRadius.circular(18)),
          child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.hub_rounded, color: Color(0xFF172B45), size: 28),
            SizedBox(width: 12),
            Expanded(child: Text('Connect an existing Home Assistant hub. Your phone talks directly to the hub; MDE Cloud is not used for this connection.', style: TextStyle(height: 1.45, color: Color(0xFF172B45)))),
          ]),
        ),
        const SizedBox(height: 24),
        const Text('Hub address', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        TextField(
          controller: _urlController,
          keyboardType: TextInputType.url,
          autocorrect: false,
          decoration: const InputDecoration(
            hintText: 'http://homeassistant.local:8123',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.link_rounded),
          ),
        ),
        const SizedBox(height: 18),
        const Text('Long-lived access token', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        TextField(
          controller: _tokenController,
          obscureText: true,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(
            hintText: _hasSavedConnection ? 'Saved securely — enter a new token to replace' : 'Paste your Home Assistant token',
            border: const OutlineInputBorder(),
            prefixIcon: const Icon(Icons.key_rounded),
          ),
        ),
        const SizedBox(height: 10),
        const Text('Create the token in your Home Assistant profile. Never share it in chat or commit it to GitHub.', style: TextStyle(color: Colors.black54, fontSize: 12, height: 1.4)),
        const SizedBox(height: 22),
        FilledButton.icon(
          onPressed: _busy ? null : _testAndSave,
          icon: _busy ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.link_rounded),
          label: Text(_busy ? 'Testing connection…' : 'Test & save securely'),
        ),
        if (_hasSavedConnection) ...[
          const SizedBox(height: 10),
          OutlinedButton.icon(onPressed: _busy ? null : _disconnect, icon: const Icon(Icons.link_off_rounded), label: const Text('Disconnect hub')),
        ],
        if (_message != null) ...[
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _success ? const Color(0xFFEAF7F2) : const Color(0xFFFFF1F0),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(_message!, style: TextStyle(color: _success ? const Color(0xFF176B50) : const Color(0xFF9B3028))),
          ),
        ],
        const SizedBox(height: 24),
        const Text('What this first connection enables', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        const SizedBox(height: 10),
        const _CapabilityRow(icon: Icons.verified_user_outlined, text: 'Token validation against your local hub'),
        const _CapabilityRow(icon: Icons.devices_other_outlined, text: 'Read entity states through the Home Assistant REST API'),
        const _CapabilityRow(icon: Icons.tune_rounded, text: 'Service commands are available to the integration layer'),
        const _CapabilityRow(icon: Icons.wifi_off_rounded, text: 'Local access works when your phone can reach the hub network'),
        const SizedBox(height: 10),
        const Text('Live device synchronization and controls inside the main dashboard are the next integration step. Use HTTPS or a trusted private network; do not expose Home Assistant directly to the public internet.', style: TextStyle(color: Colors.black54, fontSize: 12, height: 1.45)),
      ],
    ),
  );
}

class _CapabilityRow extends StatelessWidget {
  const _CapabilityRow({required this.icon, required this.text});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(children: [
      Icon(icon, size: 19, color: const Color(0xFF55A99B)),
      const SizedBox(width: 10),
      Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
    ]),
  );
}
