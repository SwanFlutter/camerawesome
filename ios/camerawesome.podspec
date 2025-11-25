#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint camerawesome.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'camerawesome'
  s.version          = '2.5.0'
  s.summary          = 'Easiest Flutter camera Plugin with builtin UI.'
  s.description      = <<-DESC
Easiest Flutter camera Plugin with builtin UI. Supporting capturing images, streaming images, 
video recording, switch sensors, autofocus, flash, filters... on Android and iOS.
                       DESC
  s.homepage         = 'https://github.com/Apparence-io/CamerAwesome'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Apparence.io' => 'contact@apparence.io' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/Sources/**/*.{h,m,mm}'
  s.public_header_files = 'Classes/Sources/**/include/*.h'
  s.dependency 'Flutter'
  s.platform = :ios, '13.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 
    'DEFINES_MODULE' => 'YES', 
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386',
    'HEADER_SEARCH_PATHS' => '$(inherited) ${PODS_ROOT}/../.symlinks/flutter/ios/Flutter.framework/Headers'
  }
  s.swift_version = '5.0'

  # Privacy manifest for camera and microphone usage
  s.resource_bundles = {
    'camerawesome_privacy' => ['Resources/PrivacyInfo.xcprivacy']
  }
end
