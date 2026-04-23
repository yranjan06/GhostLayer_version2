import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hotkey_manager/hotkey_manager.dart';
import 'package:provider/provider.dart';
import 'package:window_manager/window_manager.dart';

import 'core/services/window_service.dart';
import 'core/services/storage_service.dart';
import 'core/services/hotkey_service.dart';
import 'core/services/teleprompter_service.dart';
import 'core/services/remote_server_service.dart';
import 'ui/screens/teleprompter_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize window manager
  await windowManager.ensureInitialized();
  
  // Configure initial window
  const windowOptions = WindowOptions(
    size: Size(1200, 800),
    minimumSize: Size(400, 300),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.hidden,
    windowButtonVisibility: false,
  );
  
  await windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });
  
  // Initialize hotkey manager
  await hotKeyManager.unregisterAll();
  
  runApp(const GhostLayerApp());
}

class GhostLayerApp extends StatelessWidget {
  const GhostLayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StorageService()),
        ChangeNotifierProvider(create: (_) => WindowService()),
        ChangeNotifierProvider(create: (_) => TeleprompterService()),
        ChangeNotifierProvider(create: (_) => RemoteServerService()),
        ChangeNotifierProvider(create: (_) => HotkeyService()),
      ],
      child: const MainAppInitializer(),
    );
  }
}

class MainAppInitializer extends StatefulWidget {
  const MainAppInitializer({super.key});

  @override
  State<MainAppInitializer> createState() => _MainAppInitializerState();
}

class _MainAppInitializerState extends State<MainAppInitializer> {
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _initServices();
  }

  Future<void> _initServices() async {
    final storage = context.read<StorageService>();
    final windowService = context.read<WindowService>();
    final teleprompter = context.read<TeleprompterService>();
    final remoteServer = context.read<RemoteServerService>();
    final hotkeyService = context.read<HotkeyService>();

    await storage.initialize();
    
    // Apply initial window settings
    if (storage.settings.isPrivacyModeEnabled) {
      await windowService.togglePrivacyMode();
    }
    if (storage.settings.isClickThroughEnabled) {
      await windowService.toggleClickThrough();
    }
    
    // Start remote server
    await remoteServer.startServer(teleprompter);
    
    // Init hotkeys
    await hotkeyService.initialize(windowService, storage, teleprompter);
    
    setState(() {
      _initialized = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }
    return MaterialApp(
      title: 'GhostPrompt',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const TeleprompterScreen(),
    );
  }
}
