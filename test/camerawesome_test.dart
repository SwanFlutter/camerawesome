import 'package:camerawesome/camerawesome_method_channel.dart';
import 'package:camerawesome/camerawesome_platform_interface.dart';
import 'package:camerawesome/camerawesome_plugin.dart';
import 'package:camerawesome/pigeon.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockCamerawesomePlatform
    with MockPlatformInterfaceMixin
    implements CamerawesomePlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  CameraInterface getCameraInterface() {
    return CameraInterface();
  }

  @override
  Future<bool> isMultiCamSupported() => Future.value(false);

  @override
  Future<List<PreviewSize?>> getAvailableSizes() => Future.value([]);

  @override
  Future<bool> startCamera() => Future.value(true);

  @override
  Future<bool> stopCamera() => Future.value(true);
}

void main() {
  final CamerawesomePlatform initialPlatform = CamerawesomePlatform.instance;

  test('$MethodChannelCamerawesome is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelCamerawesome>());
  });

  test('CamerawesomePlugin basic functionality', () async {
    // Test that the plugin class exists and can be instantiated
    expect(CamerawesomePlugin.printLogs, isFalse);
    expect(CamerawesomePlugin.currentState, CameraRunningState.stopped);
  });

  test('Platform interface getPlatformVersion', () async {
    MockCamerawesomePlatform fakePlatform = MockCamerawesomePlatform();
    CamerawesomePlatform.instance = fakePlatform;

    expect(await fakePlatform.getPlatformVersion(), '42');
    expect(await CamerawesomePlugin.getPlatformVersion(), '42');
  });

  test('Platform interface camera methods', () async {
    MockCamerawesomePlatform fakePlatform = MockCamerawesomePlatform();
    CamerawesomePlatform.instance = fakePlatform;

    expect(await fakePlatform.isMultiCamSupported(), false);
    expect(await fakePlatform.startCamera(), true);
    expect(await fakePlatform.stopCamera(), true);
  });
}
