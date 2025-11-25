import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'camerawesome_platform_interface.dart';
import 'pigeon.dart';

/// An implementation of [CamerawesomePlatform] that uses method channels.
///
/// This class provides the standard Flutter plugin architecture using
/// MethodChannel for basic operations, while the main camera functionality
/// uses Pigeon for type-safe communication with native code.
class MethodChannelCamerawesome extends CamerawesomePlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('camerawesome');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }

  @override
  CameraInterface getCameraInterface() {
    return CameraInterface();
  }

  @override
  Future<bool> isMultiCamSupported() {
    return getCameraInterface().isMultiCamSupported();
  }

  @override
  Future<List<PreviewSize?>> getAvailableSizes() {
    return getCameraInterface().availableSizes();
  }

  @override
  Future<bool> startCamera() {
    return getCameraInterface().start();
  }

  @override
  Future<bool> stopCamera() {
    return getCameraInterface().stop();
  }
}
