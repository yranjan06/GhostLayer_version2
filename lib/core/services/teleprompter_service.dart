import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class TeleprompterService extends ChangeNotifier {
  String _text = "Paste your script here...";
  bool _isScrolling = false;
  int _speedStep = 3; // 1-10
  double _baseSpeed = 0.5;
  double _curvature = 1.5;
  
  ScrollController scrollController = ScrollController();
  Timer? _scrollTimer;
  
  String get text => _text;
  bool get isScrolling => _isScrolling;
  int get speedStep => _speedStep;
  
  double get effectiveSpeed => _baseSpeed * pow(_speedStep.toDouble(), _curvature);
  
  void startScroll() {
    _isScrolling = true;
    _animateScroll();
    notifyListeners();
  }
  
  void _animateScroll() {
    _scrollTimer?.cancel();
    _scrollTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      if (!_isScrolling || !scrollController.hasClients) {
        timer.cancel();
        return;
      }
      final current = scrollController.offset;
      final max = scrollController.position.maxScrollExtent;
      if (current >= max) {
        stopScroll();
        return;
      }
      scrollController.jumpTo(current + effectiveSpeed);
    });
  }
  
  void pauseScroll() {
    _isScrolling = false;
    _scrollTimer?.cancel();
    notifyListeners();
  }
  
  void stopScroll() {
    _isScrolling = false;
    _scrollTimer?.cancel();
    if (scrollController.hasClients) {
      scrollController.jumpTo(0);
    }
    notifyListeners();
  }
  
  void increaseSpeed() {
    if (_speedStep < 10) {
      _speedStep++;
      if (_isScrolling) _animateScroll();
      notifyListeners();
    }
  }
  
  void decreaseSpeed() {
    if (_speedStep > 1) {
      _speedStep--;
      if (_isScrolling) _animateScroll();
      notifyListeners();
    }
  }
  
  void setSpeedStep(int speed) {
    if (speed >= 1 && speed <= 10) {
      _speedStep = speed;
      if (_isScrolling) _animateScroll();
      notifyListeners();
    }
  }
  
  void setText(String text) {
    _text = text;
    notifyListeners();
  }

  void togglePlayPause() {
    if (_isScrolling) {
      pauseScroll();
    } else {
      startScroll();
    }
  }

  @override
  void dispose() {
    _scrollTimer?.cancel();
    scrollController.dispose();
    super.dispose();
  }
}
