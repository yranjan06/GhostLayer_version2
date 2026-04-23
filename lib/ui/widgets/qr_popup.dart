import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:provider/provider.dart';

import '../../core/services/remote_server_service.dart';

class QRPopup extends StatelessWidget {
  const QRPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<RemoteServerService>(
      builder: (context, serverService, _) {
        final url = serverService.controllerUrl;
        
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('Remote Control', style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: QrImageView(
                  data: url,
                  version: QrVersions.auto,
                  size: 200.0,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Scan to control from your phone,\nor open this URL on any device:',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 10),
              SelectableText(
                url,
                style: const TextStyle(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}
