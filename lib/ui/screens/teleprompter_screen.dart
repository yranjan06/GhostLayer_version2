import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/services/storage_service.dart';
import '../../core/services/window_service.dart';
import '../widgets/scroll_text_widget.dart';
import '../widgets/settings_panel.dart';

class TeleprompterScreen extends StatefulWidget {
  const TeleprompterScreen({super.key});

  @override
  State<TeleprompterScreen> createState() => _TeleprompterScreenState();
}

class _TeleprompterScreenState extends State<TeleprompterScreen> {
  bool _showSettings = false;

  @override
  Widget build(BuildContext context) {
    return Consumer2<StorageService, WindowService>(
      builder: (context, storage, windowService, child) {
        final settings = storage.settings;
        
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              // Main scrollable text
              const ScrollTextWidget(),
              
              // Settings Icon & Panel
              if (!settings.isClickThroughEnabled)
                Positioned(
                  top: 20,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.settings, color: Colors.white54, size: 30),
                        onPressed: () {
                          setState(() {
                            _showSettings = !_showSettings;
                          });
                        },
                      ),
                      if (_showSettings) const SettingsPanel(),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
