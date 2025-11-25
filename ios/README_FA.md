Here is the English version of your **iOS - CamerAwesome Plugin Structure** document:

---

# iOS - CamerAwesome Plugin Structure
## 📁 Updated Structure
### Key Changes:
#### 1️⃣ Folder Structure
```
ios/
├── Classes/Sources/camerawesome/
│   ├── CamerawesomePlugin.m           # Main plugin class
│   ├── CameraPreview/                 # Camera preview management
│   │   ├── CameraDeviceInfo/          # Camera device information
│   │   ├── CameraPreviewTexture/      # Texture for display
│   │   ├── MultiCameraPreview/        # Multi-camera preview
│   │   └── SingleCameraPreview/       # Single camera preview
│   ├── Controllers/                   # Various controllers
│   │   ├── Analysis/                  # Image analysis
│   │   ├── Exif/                      # EXIF data management
│   │   ├── ImageStream/               # Image stream
│   │   ├── Location/                  # GPS location
│   │   ├── Motion/                    # Motion sensor
│   │   ├── MultiCamera/               # Multi-camera control
│   │   ├── Permissions/               # Permission management
│   │   ├── PhysicalButtons/           # Physical buttons
│   │   ├── Picture/                   # Photography
│   │   ├── Sensors/                   # Camera sensors
│   │   └── Video/                     # Video recording
│   ├── Utils/                         # Utility tools
│   │   ├── AspectRatio/               # Aspect ratio calculations
│   │   ├── CaptureMode/               # Capture modes
│   │   ├── FlashMode/                 # Flash modes
│   │   ├── Sensor/                    # Sensor tools
│   │   └── CameraQualities.m          # Camera quality settings
│   ├── include/                       # Header files
│   │   └── *.h                        # All headers
│   ├── Pigeon/                        # Generated Pigeon code
│   │   └── Pigeon.m
│   └── PrivacyInfo.xcprivacy          # Privacy manifest
├── Resources/
│   └── PrivacyInfo.xcprivacy          # Main privacy manifest
├── Assets/
│   └── .gitkeep
└── camerawesome.podspec               # CocoaPods settings
```

---

## 🔧 Key Files
### `camerawesome.podspec`
Updated CocoaPods settings:
```ruby
Pod::Spec.new do |s|
  s.name             = 'camerawesome'
  s.version          = '2.5.0'
  s.summary          = 'Easiest Flutter camera Plugin with builtin UI.'

  s.homepage         = 'https://github.com/Apparence-io/CamerAwesome'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Apparence.io' => 'contact@apparence.io' }

  s.source_files     = 'Classes/Sources/**/*.{h,m,mm}'
  s.public_header_files = 'Classes/Sources/**/include/*.h'

  s.platform = :ios, '13.0'
  s.swift_version = '5.0'

  # Privacy manifest
  s.resource_bundles = {
    'camerawesome_privacy' => ['Resources/PrivacyInfo.xcprivacy']
  }
end
```

#### Important Settings:
- **iOS Minimum**: 13.0
- **Swift Version**: 5.0
- **Source Files**: All `.h`, `.m`, `.mm` files in `Classes/Sources/`
- **Public Headers**: Only headers inside `include/`

### `PrivacyInfo.xcprivacy`
Privacy Manifest for the App Store:
This file declares the following information to Apple:

#### ✅ Collected Data:
1. **Photos/Videos**
   - Purpose: App functionality
   - Tracking: No
   - Linked: No
2. **Precise Location**
   - Purpose: App functionality (EXIF GPS)
   - Tracking: No
   - Linked: No

#### ✅ APIs Used:
1. **File Timestamp** (C617.1)
   - For managing photo/video files
2. **User Defaults** (CA92.1)
   - For storing settings

---

## 📝 Required Permissions
Add these permissions to your app's `Info.plist` file:
```xml
<!-- Camera -->
<key>NSCameraUsageDescription</key>
<string>This app needs access to the camera for taking photos and recording videos</string>
<!-- Microphone (for video with audio) -->
<key>NSMicrophoneUsageDescription</key>
<string>This app needs access to the microphone for recording audio in videos</string>
<!-- Photo Library (for saving) -->
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs access to the photo library to save photos and videos</string>
<key>NSPhotoLibraryAddUsageDescription</key>
<string>This app wants to save photos and videos to your photo library</string>
<!-- Location (optional - for EXIF GPS) -->
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs access to your location to add GPS data to photos</string>
```

---

## 🎯 iOS Features
### 1️⃣ Multi-Camera Support
Supports simultaneous use of multiple cameras (iPhone 11 Pro and later):
- Wide-angle
- Ultra-wide-angle
- Telephoto
- TrueDepth (front camera)

### 2️⃣ Camera Features
- ✅ Auto Focus
- ✅ Flash (Auto/On/Off/Torch)
- ✅ Zoom (Optical & Digital)
- ✅ Exposure Control
- ✅ White Balance
- ✅ HDR
- ✅ Portrait Mode (on supported devices)

### 3️⃣ Video Recording
- ✅ 4K Recording
- ✅ 1080p/720p
- ✅ Frame Rate Control (30/60 fps)
- ✅ Video Stabilization
- ✅ Audio Recording
- ✅ Pause/Resume

### 4️⃣ Image Analysis
- ✅ Real-time Image Stream
- ✅ Face Detection
- ✅ Barcode/QR Code Scanning
- ✅ Custom ML Models

---

## 🔄 Changes from the Previous Version

| Item                | Before | After  |
|---------------------|--------|--------|
| Minimum iOS         | 11.0   | 13.0   |
| Swift Version       | 5.0    | 5.0    |
| Privacy Manifest    | ❌     | ✅     |
| Multi-Camera        | ✅     | ✅     |
| Pigeon Integration  | ✅     | ✅     |

---

## 🚀 How to Use
### Install Dependencies:
```bash
cd ios
pod install
```

### Build:
```bash
cd ..
flutter build ios
```

---

## 📱 Supported Devices
- **iPhone**: 6s and later
- **iPad**: Air 2 and later, Mini 4 and later, Pro (all)
- **iPod Touch**: 7th generation and later

---

## ⚠️ Important Notes
1. **Privacy Manifest**: Required by Apple for iOS 17 and later.
2. **Permissions**: Always provide clear descriptions for permissions.
3. **Multi-Camera**: Only works on iPhone 11 Pro and later.
4. **Simulator**: Some features may not work in the simulator.

---

## 🐛 Troubleshooting
### Issue: "No such module 'camerawesome'"
```bash
cd ios
pod deintegrate
pod install
```

### Issue: Build Error
```bash
flutter clean
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..
flutter build ios
```

---

## ✅ Status
- ✅ Folder structure cleaned up
- ✅ Unnecessary template files removed
- ✅ `camerawesome.podspec` updated
- ✅ Privacy Manifest added
- ✅ All controllers and utilities organized
- ✅ Pigeon integration active

---

## 📞 Support
For iOS issues:
- GitHub Issues: [https://github.com/Apparence-io/CamerAwesome/issues](https://github.com/Apparence-io/CamerAwesome/issues)
- Documentation: [https://github.com/Apparence-io/CamerAwesome](https://github.com/Apparence-io/CamerAwesome)

---
**Update Date**: November 24, 2025
**Version**: 2.6.0
**iOS Minimum**: 13.0