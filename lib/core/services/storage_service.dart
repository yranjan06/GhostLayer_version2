import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/settings.dart';

class StorageService extends ChangeNotifier {
  SharedPreferences? _prefs;
  Settings _settings = Settings();
  
  Settings get settings => _settings;
  
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    
    _settings = Settings(
      isPrivacyModeEnabled: _prefs?.getBool('isPrivacyModeEnabled') ?? false,
      isClickThroughEnabled: _prefs?.getBool('isClickThroughEnabled') ?? false,
      isAlwaysOnTop: _prefs?.getBool('isAlwaysOnTop') ?? true,
      fontSize: _prefs?.getDouble('fontSize') ?? 48.0,
      textOpacity: _prefs?.getDouble('textOpacity') ?? 1.0,
      colorValue: _prefs?.getInt('colorValue') ?? 0xFFFFFFFF,
      windowOpacity: _prefs?.getDouble('windowOpacity') ?? 1.0,
      hotkeyShowHide: _prefs?.getString('hotkeyShowHide') ?? 'cmd+shift+h',
      hotkeyPrivacyMode: _prefs?.getString('hotkeyPrivacyMode') ?? 'cmd+shift+p',
      hotkeyClickThrough: _prefs?.getString('hotkeyClickThrough') ?? 'cmd+shift+c',
      hotkeyPlayPause: _prefs?.getString('hotkeyPlayPause') ?? 'cmd+shift+space',
      hotkeySpeedUp: _prefs?.getString('hotkeySpeedUp') ?? 'arrow up',
      hotkeySpeedDown: _prefs?.getString('hotkeySpeedDown') ?? 'arrow down',
      hotkeyQR: _prefs?.getString('hotkeyQR') ?? 'cmd+shift+r',
    );
    notifyListeners();
  }

  Future<void> updateSettings(Settings newSettings) async {
    _settings = newSettings;
    await _prefs?.setBool('isPrivacyModeEnabled', _settings.isPrivacyModeEnabled);
    await _prefs?.setBool('isClickThroughEnabled', _settings.isClickThroughEnabled);
    await _prefs?.setBool('isAlwaysOnTop', _settings.isAlwaysOnTop);
    await _prefs?.setDouble('fontSize', _settings.fontSize);
    await _prefs?.setDouble('textOpacity', _settings.textOpacity);
    await _prefs?.setInt('colorValue', _settings.colorValue);
    await _prefs?.setDouble('windowOpacity', _settings.windowOpacity);
    await _prefs?.setString('hotkeyShowHide', _settings.hotkeyShowHide);
    await _prefs?.setString('hotkeyPrivacyMode', _settings.hotkeyPrivacyMode);
    await _prefs?.setString('hotkeyClickThrough', _settings.hotkeyClickThrough);
    await _prefs?.setString('hotkeyPlayPause', _settings.hotkeyPlayPause);
    await _prefs?.setString('hotkeySpeedUp', _settings.hotkeySpeedUp);
    await _prefs?.setString('hotkeySpeedDown', _settings.hotkeySpeedDown);
    await _prefs?.setString('hotkeyQR', _settings.hotkeyQR);
    notifyListeners();
  }
}
