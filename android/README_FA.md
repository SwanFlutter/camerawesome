Here is the English version of your **Android - CamerAwesome Plugin Structure** document:

---

# Android - CamerAwesome Plugin Structure
## 📁 Updated Structure
### Key Changes:
#### 1️⃣ Package Name
- **Before**: `com.example.camerawesome`
- **After**: `io.apparence.camerawesome`

#### 2️⃣ Folder Structure
```
android/
├── src/main/
│   ├── kotlin/io/apparence/camerawesome/
│   │   ├── CamerawesomePlugin.kt          # Main plugin class
│   │   ├── CamerawesomePlugin.java        # Legacy Java version
│   │   ├── buttons/                       # Physical button management
│   │   │   ├── PhysicalButtonsHandler.kt
│   │   │   └── PlayerService.kt
│   │   ├── cameraX/                       # CameraX implementation
│   │   │   ├── CameraAwesomeX.kt          # Main CameraX class
│   │   │   ├── CameraXState.kt            # State management
│   │   │   ├── Pigeon.kt                  # Generated Pigeon code
│   │   │   ├── AnalysisImageConverter.kt  # Image conversion for analysis
│   │   │   ├── AutoFitPreviewBuilder.kt   # Preview builder
│   │   │   ├── CameraCapabilities.kt      # Camera capabilities
│   │   │   ├── CameraPermissions.kt       # Permission management
│   │   │   ├── ImageAnalysisBuilder.kt    # Image analysis
│   │   │   └── OrientationStreamListener.kt
│   │   ├── exceptions/                    # Custom exceptions
│   │   │   ├── CameraManagerException.java
│   │   │   ├── CameraPreviewException.java
│   │   │   └── PermissionNotDeclaredException.kt
│   │   ├── image/                         # Image processing
│   │   │   ├── ImgConverter.java
│   │   │   ├── ImgConverterThreaded.java
│   │   │   └── YuvToJpgConverter.java
│   │   ├── models/                        # Data models
│   │   │   ├── CameraCharacteristicsModel.java
│   │   │   └── FlashMode.java
│   │   ├── sensors/                       # Sensors
│   │   │   ├── BasicLuminosityNotifier.java
│   │   │   ├── CameraSensor.java
│   │   │   ├── LuminosityNotifier.java
│   │   │   ├── SensorOrientation.kt
│   │   │   └── SensorOrientationListener.kt
│   │   ├── surface/                       # Surface management
│   │   │   ├── FlutterSurfaceFactory.java
│   │   │   └── SurfaceFactory.java
│   │   └── utils/                         # Utility tools
│   │       ├── CameraCharacteristicsUtils.kt
│   │       ├── CameraProviderUtils.kt
│   │       └── ResettableCountDownLatch.kt
│   └── AndroidManifest.xml                # Manifest with permissions
├── build.gradle                           # Updated Gradle settings
├── gradle.properties                      # Gradle properties
└── settings.gradle                        # Project settings
```

---

## 🔧 Key Files
### `build.gradle`
Updated settings:
- **Kotlin**: 2.0.21
- **Gradle Plugin**: 8.7.3
- **compileSdk**: 35
- **minSdk**: 24
- **targetSdk**: 35
- **Java**: 17

#### Main Dependencies:
```gradle
// CameraX 1.4.2
androidx.camera:camera-core
androidx.camera:camera-camera2
androidx.camera:camera-lifecycle
androidx.camera:camera-video
androidx.camera:camera-view
androidx.camera:camera-extensions
// RxJava 3
io.reactivex.rxjava3:rxjava:3.1.10
io.reactivex.rxjava3:rxandroid:3.0.2
// Coroutines
kotlinx-coroutines-android:1.9.0
// Google Services
play-services-location:21.3.0
guava:33.4.0-android
// AndroidX
exifinterface:1.3.7
media:1.7.0
```

### `AndroidManifest.xml`
All required permissions are added by default:

#### ✅ Added Permissions:
**Camera:**
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-feature android:name="android.hardware.camera" />
<uses-feature android:name="android.hardware.camera.autofocus" />
<uses-feature android:name="android.hardware.camera.flash" />
```

**Audio (for video):**
```xml
<uses-permission android:name="android.permission.RECORD_AUDIO" />
```

**Storage:**
```xml
<!-- Android 10 and below -->
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"
    android:maxSdkVersion="28" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"
    android:maxSdkVersion="32" />
<!-- Android 13+ -->
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />
<uses-permission android:name="android.permission.READ_MEDIA_VIDEO" />
```

**Location (optional - for EXIF GPS):**
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

**Foreground Service (for video recording):**
```xml
<uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
<uses-permission android:name="android.permission.FOREGROUND_SERVICE_CAMERA" />
```

### `gradle.properties`
```properties
org.gradle.jvmargs=-Xmx2048M -Dfile.encoding=UTF-8
android.useAndroidX=true
android.enableJetifier=true
kotlin.code.style=official
```

---

## 🚀 How to Use in Flutter Project
### In `android/app/build.gradle`:
```gradle
android {
    compileSdk 35

    defaultConfig {
        minSdk 24
        targetSdk 35
    }
}
```

### Request Permissions at Runtime:
The plugin automatically manages permissions, but you can use this Dart code:
```dart
final permissions = await CamerawesomePlugin.checkAndRequestPermissions(
  saveGpsLocation: true,
);
```

---

## 📝 Important Notes
1. **CameraX**: This plugin uses CameraX, the modern and powerful Android camera API.
2. **Minimum SDK**: Requires at least Android 7.0 (API 24).
3. **Permissions**: All permissions are defined in the manifest, but must also be requested at runtime.
4. **Pigeon**: Native communication code is automatically generated.

---

## 🔄 Changes from the Old Version

| Item                | Old Version | New Version |
|---------------------|-------------|-------------|
| Package             | com.example | io.apparence |
| Kotlin              | 1.8.10      | 2.0.21      |
| Gradle              | 7.3.1       | 8.7.3       |
| compileSdk          | 33          | 35          |
| CameraX             | 1.4.2       | 1.4.2       |
| Java                | 1.8         | 17          |
| Coroutines          | 1.7.3       | 1.9.0       |
| RxJava              | 3.0.4       | 3.1.10      |

---

## ✅ Status
- ✅ Folder structure cleaned up
- ✅ Package name changed to `io.apparence.camerawesome`
- ✅ All imports updated
- ✅ Dependencies updated to the latest versions
- ✅ Permissions added to the manifest
- ✅ Gradle updated to the new version
- ✅ Old folders removed

---

## 🎯 Next Steps
To complete the Android work:
1. Test the build in a sample project.
2. Review ProGuard rules (if needed).
3. Test permissions on a real device.
4. Check CameraX performance on different devices.