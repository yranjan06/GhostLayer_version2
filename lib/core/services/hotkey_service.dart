import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:hotkey_manager/hotkey_manager.dart';

import 'window_service.dart';
import 'storage_service.dart';
import 'teleprompter_service.dart';

class HotkeyService extends ChangeNotifier {
  WindowService? _windowService;
  StorageService? _storageService;
  TeleprompterService? _teleprompterService;
  bool _isInitialized = false;
  
  final Map<String, HotKey> _registeredHotkeys = {};
  
  HotkeyService();
  
  bool get isInitialized => _isInitialized;
  
  void setServices(WindowService windowService, StorageService storageService, TeleprompterService teleprompterService) {
    _windowService = windowService;
    _storageService = storageService;
    _teleprompterService = teleprompterService;
  }
  
  Future<void> initialize(WindowService windowService, StorageService storageService, TeleprompterService teleprompterService) async {
    if (_isInitialized) return;
    
    setServices(windowService, storageService, teleprompterService);
    
    try {
      await _registerDefaultHotkeys();
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Error initializing hotkeys: $e');
    }
  }
  
  Future<void> _registerDefaultHotkeys() async {
    if (_windowService == null || _storageService == null || _teleprompterService == null) return;
    
    final settings = _storageService!.settings;
    
    // Show/Hide overlay: Cmd+Shift+H
    await registerHotkey('showHide', settings.hotkeyShowHide, () => _windowService!.toggleVisibility());
    
    // Toggle Privacy Mode: Cmd+Shift+P  
    await registerHotkey('privacyMode', settings.hotkeyPrivacyMode, () => _windowService!.togglePrivacyMode());
    
    // Toggle Click-Through: Cmd+Shift+C
    await registerHotkey('clickThrough', settings.hotkeyClickThrough, () => _windowService!.toggleClickThrough());
    
    // Play/Pause: Cmd+Shift+Space
    await registerHotkey('playPause', settings.hotkeyPlayPause, () => _teleprompterService!.togglePlayPause());
    
    // Arrow up / down
    await registerHotkey('speedUp', settings.hotkeySpeedUp, () => _teleprompterService!.increaseSpeed());
    await registerHotkey('speedDown', settings.hotkeySpeedDown, () => _teleprompterService!.decreaseSpeed());
    
    // QR Code
    // We will handle QR hotkey elsewhere, or via a callback injected later if needed, but for now we just register it to broadcast
  }
  
  Future<void> registerHotkey(String id, String hotkeyString, VoidCallback callback) async {
    try {
      final hotkey = _parseHotkeyString(hotkeyString);
      if (hotkey == null) return;
      
      if (_registeredHotkeys.containsKey(id)) {
        await hotKeyManager.unregister(_registeredHotkeys[id]!);
      }
      
      await hotKeyManager.register(hotkey, keyDownHandler: (hotKey) {
        callback();
      });
      
      _registeredHotkeys[id] = hotkey;
    } catch (e) {
      debugPrint('Error registering hotkey $id: $e');
    }
  }
  
  HotKey? _parseHotkeyString(String hotkeyString) {
    try {
      final parts = hotkeyString.toLowerCase().split('+');
      final modifiers = <HotKeyModifier>[];
      LogicalKeyboardKey? key;
      
      for (final part in parts) {
        switch (part.trim()) {
          case 'cmd':
          case 'meta':
            modifiers.add(HotKeyModifier.meta);
            break;
          case 'ctrl':
          case 'control':
            modifiers.add(HotKeyModifier.control);
            break;
          case 'alt':
          case 'option':
            modifiers.add(HotKeyModifier.alt);
            break;
          case 'shift':
            modifiers.add(HotKeyModifier.shift);
            break;
          case 'space':
            key = LogicalKeyboardKey.space;
            break;
          case 'arrow up':
          case 'up':
            key = LogicalKeyboardKey.arrowUp;
            break;
          case 'arrow down':
          case 'down':
            key = LogicalKeyboardKey.arrowDown;
            break;
          default:
            if (part.length == 1) {
              final charCode = part.codeUnitAt(0);
              if (charCode >= 97 && charCode <= 122) { // a-z
                key = LogicalKeyboardKey.findKeyByKeyId(0x00000000061 + (charCode - 97));
              }
            }
            break;
        }
      }
      
      if (key != null) {
        return HotKey(key: key, modifiers: modifiers);
      }
      
      return null;
    } catch (e) {
      return null;
    }
  }
  
  @override
  void dispose() {
    for (final hk in _registeredHotkeys.values) {
      hotKeyManager.unregister(hk);
    }
    super.dispose();
  }
}