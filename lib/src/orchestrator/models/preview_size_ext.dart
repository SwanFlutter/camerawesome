import 'dart:ui';

import 'package:camerawesome/pigeon.dart';

/// Extension methods for PreviewSize
extension PreviewSizeExtension on PreviewSize {
  /// Convert PreviewSize to Flutter Size
  Size toSize() {
    return Size(width, height);
  }

  /// Get aspect ratio
  double get aspectRatio => width / height;

  /// Check if size is landscape
  bool get isLandscape => width > height;

  /// Check if size is portrait
  bool get isPortrait => height > width;

  /// Check if size is square
  bool get isSquare => width == height;
}
