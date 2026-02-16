import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isPublic = false;
  bool hasSubscription = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Public by default'),
            subtitle: const Text('MVP default must remain private'),
            value: isPublic,
            onChanged: (value) => setState(() => isPublic = value),
          ),
          SwitchListTile(
            title: const Text('Subscription Active'),
            subtitle: const Text('Controls toon generation availability'),
            value: hasSubscription,
            onChanged: (value) => setState(() => hasSubscription = value),
          ),
        ],
      ),
    );
  }
}
