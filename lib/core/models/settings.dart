import 'package:flutter/material.dart';

class Settings {
  bool isPrivacyModeEnabled;
  bool isClickThroughEnabled;
  bool isAlwaysOnTop;
  
  // Teleprompter settings
  double fontSize;
  double textOpacity;
  int colorValue;
  
  double windowOpacity;
  
  String hotkeyShowHide;
  String hotkeyPrivacyMode;
  String hotkeyClickThrough;
  String hotkeyPlayPause;
  String hotkeySpeedUp;
  String hotkeySpeedDown;
  String hotkeyQR;

  Settings({
    this.isPrivacyModeEnabled = false,
    this.isClickThroughEnabled = false,
    this.isAlwaysOnTop = true,
    this.fontSize = 48.0,
    this.textOpacity = 1.0,
    this.colorValue = 0xFFFFFFFF, // white
    this.windowOpacity = 1.0,
    this.hotkeyShowHide = 'cmd+shift+h',
    this.hotkeyPrivacyMode = 'cmd+shift+p',
    this.hotkeyClickThrough = 'cmd+shift+c',
    this.hotkeyPlayPause = 'cmd+shift+space',
    this.hotkeySpeedUp = 'arrow up',
    this.hotkeySpeedDown = 'arrow down',
    this.hotkeyQR = 'cmd+shift+r',
  });

  Settings copyWith({
    bool? isPrivacyModeEnabled,
    bool? isClickThroughEnabled,
    bool? isAlwaysOnTop,
    double? fontSize,
    double? textOpacity,
    int? colorValue,
    double? windowOpacity,
    String? hotkeyShowHide,
    String? hotkeyPrivacyMode,
    String? hotkeyClickThrough,
    String? hotkeyPlayPause,
    String? hotkeySpeedUp,
    String? hotkeySpeedDown,
    String? hotkeyQR,
  }) {
    return Settings(
      isPrivacyModeEnabled: isPrivacyModeEnabled ?? this.isPrivacyModeEnabled,
      isClickThroughEnabled: isClickThroughEnabled ?? this.isClickThroughEnabled,
      isAlwaysOnTop: isAlwaysOnTop ?? this.isAlwaysOnTop,
      fontSize: fontSize ?? this.fontSize,
      textOpacity: textOpacity ?? this.textOpacity,
      colorValue: colorValue ?? this.colorValue,
      windowOpacity: windowOpacity ?? this.windowOpacity,
      hotkeyShowHide: hotkeyShowHide ?? this.hotkeyShowHide,
      hotkeyPrivacyMode: hotkeyPrivacyMode ?? this.hotkeyPrivacyMode,
      hotkeyClickThrough: hotkeyClickThrough ?? this.hotkeyClickThrough,
      hotkeyPlayPause: hotkeyPlayPause ?? this.hotkeyPlayPause,
      hotkeySpeedUp: hotkeySpeedUp ?? this.hotkeySpeedUp,
      hotkeySpeedDown: hotkeySpeedDown ?? this.hotkeySpeedDown,
      hotkeyQR: hotkeyQR ?? this.hotkeyQR,
    );
  }
}
