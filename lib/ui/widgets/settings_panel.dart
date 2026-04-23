import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/services/storage_service.dart';
import '../../core/services/window_service.dart';
import '../../core/services/remote_server_service.dart';
import '../../core/services/teleprompter_service.dart';
import 'qr_popup.dart';

class SettingsPanel extends StatelessWidget {
  const SettingsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      decoration: BoxDecoration(
        color: Colors.grey[900]?.withOpacity(0.95),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      padding: const EdgeInsets.all(16),
      child: Consumer4<StorageService, WindowService, RemoteServerService, TeleprompterService>(
        builder: (context, storage, windowService, serverService, teleprompter, child) {
          final settings = storage.settings;

          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Settings',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Divider(color: Colors.white24),
              
              // Text Settings
              const Text('Font Size', style: TextStyle(color: Colors.white70)),
              Slider(
                value: settings.fontSize,
                min: 16,
                max: 72,
                divisions: 28,
                label: settings.fontSize.round().toString(),
                onChanged: (val) {
                  final s = settings.copyWith(fontSize: val);
                  storage.updateSettings(s);
                },
              ),
              
              const Text('Text Opacity', style: TextStyle(color: Colors.white70)),
              Slider(
                value: settings.textOpacity,
                min: 0.1,
                max: 1.0,
                divisions: 9,
                label: settings.textOpacity.toStringAsFixed(1),
                onChanged: (val) {
                  final s = settings.copyWith(textOpacity: val);
                  storage.updateSettings(s);
                },
              ),
              
              // Color Picker (simple)
              const Text('Text Color', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ColorBtn(color: Colors.white, selected: settings.colorValue == Colors.white.value, onTap: () => storage.updateSettings(settings.copyWith(colorValue: Colors.white.value))),
                  _ColorBtn(color: Colors.greenAccent, selected: settings.colorValue == Colors.greenAccent.value, onTap: () => storage.updateSettings(settings.copyWith(colorValue: Colors.greenAccent.value))),
                  _ColorBtn(color: Colors.yellowAccent, selected: settings.colorValue == Colors.yellowAccent.value, onTap: () => storage.updateSettings(settings.copyWith(colorValue: Colors.yellowAccent.value))),
                  _ColorBtn(color: Colors.cyanAccent, selected: settings.colorValue == Colors.cyanAccent.value, onTap: () => storage.updateSettings(settings.copyWith(colorValue: Colors.cyanAccent.value))),
                ],
              ),
              
              const Divider(color: Colors.white24),
              
              // Toggles
              SwitchListTile(
                title: const Text('Privacy Mode (Hide in Screen Share)', style: TextStyle(color: Colors.white, fontSize: 13)),
                value: settings.isPrivacyModeEnabled,
                activeColor: Colors.blueAccent,
                onChanged: (val) => windowService.togglePrivacyMode(),
              ),
              
              SwitchListTile(
                title: const Text('Click-Through', style: TextStyle(color: Colors.white, fontSize: 13)),
                value: settings.isClickThroughEnabled,
                activeColor: Colors.blueAccent,
                onChanged: (val) => windowService.toggleClickThrough(),
              ),
              
              const Divider(color: Colors.white24),
              
              // Server Info
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  serverService.isRunning 
                    ? 'Server: ${serverService.controllerUrl}' 
                    : 'Server: Starting...',
                  style: const TextStyle(color: Colors.greenAccent, fontSize: 12),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.qr_code, color: Colors.white),
                  onPressed: () {
                    showDialog(context: context, builder: (_) => const QRPopup());
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ColorBtn extends StatelessWidget {
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _ColorBtn({required this.color, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: selected ? Border.all(color: Colors.blueAccent, width: 3) : null,
        ),
      ),
    );
  }
}
