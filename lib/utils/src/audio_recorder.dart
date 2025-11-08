import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

class AudioRecorder {
  static const _channel = MethodChannel('com.srisoftwarez.audio_recorder');

  static Future<bool> requestMicPermission() async {
    var status = await Permission.microphone.status;
    if (!status.isGranted) {
      status = await Permission.microphone.request();
    }
    return status.isGranted;
  }

  static Future<void> startRecording() async {
    if (await requestMicPermission()) {
      await _channel.invokeMethod('startRecording');
    }
  }

  static Future<String?> stopRecording() async {
    final String? path = await _channel.invokeMethod('stopRecording');
    return path;
  }
}
