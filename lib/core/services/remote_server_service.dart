import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf_web_socket/shelf_web_socket.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import 'teleprompter_service.dart';

class RemoteServerService extends ChangeNotifier {
  HttpServer? _server;
  final Set<WebSocketChannel> _clients = {};
  String? _localIp;
  int _port = 8080;
  bool _isRunning = false;
  TeleprompterService? _teleprompterService;

  String? get localIp => _localIp;
  int get port => _port;
  bool get isRunning => _isRunning;

  String get controllerUrl => 'http://$_localIp:$_port/control';

  Future<void> startServer(TeleprompterService teleprompterService) async {
    _teleprompterService = teleprompterService;
    _teleprompterService!.addListener(_broadcastState);

    try {
      final info = NetworkInfo();
      _localIp = await info.getWifiIP();
    } catch (e) {
      debugPrint("Could not get IP: $e");
    }
    
    // Fallback IP if network_info_plus fails
    if (_localIp == null || _localIp!.isEmpty) {
      try {
        final interfaces = await NetworkInterface.list(type: InternetAddressType.IPv4);
        for (var interface in interfaces) {
          if (interface.name.contains('en')) {
            _localIp = interface.addresses.first.address;
            break;
          }
        }
      } catch (e) {
        debugPrint("Fallback IP fetch failed: $e");
      }
    }

    _localIp ??= '127.0.0.1';

    final router = Router();

    // Serve controller HTML page
    router.get('/control', (Request request) async {
      try {
        final html = await rootBundle.loadString('assets/controller.html');
        return Response.ok(html, headers: {'content-type': 'text/html'});
      } catch (e) {
        return Response.internalServerError(body: "Error loading controller HTML");
      }
    });

    // WebSocket endpoint
    router.get('/ws', webSocketHandler((WebSocketChannel channel) {
      _clients.add(channel);
      // Send current state
      channel.sink.add(jsonEncode({
        'type': 'state',
        'scrolling': _teleprompterService!.isScrolling,
        'speed': _teleprompterService!.speedStep,
        'text': _teleprompterService!.text,
      }));
      
      // Listen for commands
      channel.stream.listen((message) {
        try {
          final data = jsonDecode(message);
          switch (data['type']) {
            case 'setText':
              _teleprompterService!.setText(data['text']);
              break;
            case 'play':
              _teleprompterService!.startScroll();
              break;
            case 'pause':
              _teleprompterService!.pauseScroll();
              break;
            case 'stop':
              _teleprompterService!.stopScroll();
              break;
            case 'setSpeed':
              _teleprompterService!.setSpeedStep(data['speed']);
              break;
            case 'clear':
              _teleprompterService!.setText('');
              break;
          }
          // The listener on TeleprompterService will trigger _broadcastState
        } catch (e) {
          debugPrint("WebSocket message error: $e");
        }
      }, onDone: () {
        _clients.remove(channel);
      });
    }));

    try {
      _server = await shelf_io.serve(router.call, '0.0.0.0', _port);
      _isRunning = true;
      notifyListeners();
      debugPrint("Server running on $controllerUrl");
    } catch (e) {
      debugPrint("Server failed to start: $e");
    }
  }

  void _broadcastState() {
    if (_teleprompterService == null) return;
    final message = jsonEncode({
      'type': 'state',
      'scrolling': _teleprompterService!.isScrolling,
      'speed': _teleprompterService!.speedStep,
      'text': _teleprompterService!.text,
    });
    for (final client in _clients) {
      client.sink.add(message);
    }
  }

  @override
  void dispose() {
    _teleprompterService?.removeListener(_broadcastState);
    _server?.close();
    super.dispose();
  }
}
