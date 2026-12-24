import 'package:flutter/material.dart';

class AssistantPage extends StatelessWidget {
  const AssistantPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('MDE Assistant', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    const Text('A smarter way to manage your home.', style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 28),
    Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: const Color(0xFFFFFFFF), borderRadius: BorderRadius.circular(24)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(Icons.auto_awesome, size: 30, color: Color(0xFF55C6B2)),
      SizedBox(height: 14),
      Text('Your home assistant is getting ready', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      SizedBox(height: 8),
      Text('Natural-language control and proactive suggestions will be enabled after secure device permissions and command execution are ready.', style: TextStyle(color: Colors.black87, height: 1.45)),
    ])),
    const SizedBox(height: 20),
    const Text('Try asking', style: TextStyle(fontWeight: FontWeight.bold)),
    const SizedBox(height: 10),
    const _Prompt('Turn off the living room lights'),
    const _Prompt('Set the bedroom to 23°'),
    const _Prompt('Is any device offline?'),
  ]);
}

class _Prompt extends StatelessWidget {
  const _Prompt(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(leading: const Icon(Icons.chat_bubble_outline), title: Text(text), trailing: const Icon(Icons.arrow_forward_ios, size: 14)));
}
