#
#  Be sure to run `pod spec lint GravityDockToBid.podspec' to ensure this is a
#  valid spec and to remove all comments including this before submitting the spec.
#
#  To learn more about Podspec attributes see https://guides.cocoapods.org/syntax/podspec.html
#  To see working Podspecs in the CocoaPods repo see https://github.com/CocoaPods/Specs/
#

Pod::Spec.new do |spec|
  spec.name         = "GravityDockToBid"
  spec.version      = "1.0.0"
  spec.summary      = "ToBid（WindMill）广告变现 SDK 的 GravityDock 适配模块。"
  spec.homepage     = "https://github.com/GravityInfinite/ios-dock-tobid"
  spec.license      = { :type => "MIT", :file => "LICENSE" }
  spec.author             = { "GravityEngine" => "pony@gravity-engine.com" }
  spec.source       = { :git => "https://github.com/GravityInfinite/ios-dock-tobid.git", :tag => spec.version.to_s }

  spec.platform     = :ios, "12.0"
  spec.swift_version = "5.0"
  spec.dependency 'GravityDockSDK', '>= 1.0.2'
  spec.dependency 'ToBid-iOS', '5.11.0'
  spec.vendored_frameworks = "GravityDockToBid.xcframework"
  spec.libraries = "c++"
  spec.requires_arc  = true
  # WindMillSDK.h 仅提供 arm64 分支，模拟器不支持 x86_64
  spec.pod_target_xcconfig = { "EXCLUDED_ARCHS[sdk=iphonesimulator*]" => "x86_64" }
  spec.user_target_xcconfig = { "EXCLUDED_ARCHS[sdk=iphonesimulator*]" => "x86_64" }
end
