import 'dart:js_interop';
import 'package:flutter/foundation.dart';

@JS('window.promptInstall')
external void _promptInstall();

void promptPwaInstall() {
  if (kIsWeb) {
    try {
      _promptInstall();
    } catch (e) {
      debugPrint('Error prompting install: $e');
    }
  }
}
