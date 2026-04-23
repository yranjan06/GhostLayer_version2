import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/services/teleprompter_service.dart';
import '../../core/services/storage_service.dart';

class ScrollTextWidget extends StatelessWidget {
  const ScrollTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<TeleprompterService, StorageService>(
      builder: (context, teleprompter, storage, child) {
        final settings = storage.settings;
        final color = Color(settings.colorValue);
        
        return Container(
          color: Colors.transparent,
          width: double.infinity,
          height: double.infinity,
          child: SingleChildScrollView(
            controller: teleprompter.scrollController,
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 80.0),
            child: Text(
              teleprompter.text,
              style: TextStyle(
                fontSize: settings.fontSize,
                color: color.withOpacity(settings.textOpacity),
                fontWeight: FontWeight.bold,
                height: 1.5,
                shadows: [
                  Shadow(
                    offset: const Offset(1, 1),
                    blurRadius: 2.0,
                    color: Colors.black.withOpacity(0.5),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      },
    );
  }
}
