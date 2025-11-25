import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'camerawesome_method_channel.dart';
import 'pigeon.dart';

abstract class CamerawesomePlatform extends PlatformInterface {
  /// Constructs a CamerawesomePlatform.
  CamerawesomePlatform() : super(token: _token);

  static final Object _token = Object();

  static CamerawesomePlatform _instance = MethodChannelCamerawesome();

  /// The default instance of [CamerawesomePlatform] to use.
  ///
  /// Defaults to [MethodChannelCamerawesome].
  static CamerawesomePlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [CamerawesomePlatform] when
  /// they register themselves.
  static set instance(CamerawesomePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Get platform version (for testing and debugging)
  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  /// Get the camera interface for direct native communication
  CameraInterface getCameraInterface() {
    return CameraInterface();
  }

  /// Check if multi-camera is supported
  Future<bool> isMultiCamSupported() {
    return getCameraInterface().isMultiCamSupported();
  }

  /// Get available camera sizes
  Future<List<PreviewSize?>> getAvailableSizes() {
    return getCameraInterface().availableSizes();
  }

  /// Start camera
  Future<bool> startCamera() {
    return getCameraInterface().start();
  }

  /// Stop camera
  Future<bool> stopCamera() {
    return getCameraInterface().stop();
  }
}
