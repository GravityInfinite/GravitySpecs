#
#  Be sure to run `pod spec lint GravityDockSigmob.podspec' to ensure this is a
#  valid spec and to remove all comments including this before submitting the spec.
#
#  To learn more about Podspec attributes see https://guides.cocoapods.org/syntax/podspec.html
#  To see working Podspecs in the CocoaPods repo see https://github.com/CocoaPods/Specs/
#

Pod::Spec.new do |spec|
  spec.name         = "GravityDockSigmob"
  spec.version      = "5.1.4.1"
  spec.summary      = "Sigmob（WindAd）广告变现 SDK 的 GravityDock 适配模块。"
  spec.homepage     = "https://github.com/GravityInfinite/ios-dock-sigmob"
  spec.license      = { :type => "MIT", :file => "LICENSE" }
  spec.author             = { "GravityEngine" => "pony@gravity-engine.com" }
  spec.source       = { :git => "https://github.com/GravityInfinite/ios-dock-sigmob.git", :tag => spec.version.to_s }

  spec.platform     = :ios, "12.0"
  spec.swift_version = "5.0"
  spec.dependency 'GravityDockSDK', '>= 1.0.2'
  spec.vendored_frameworks = "GravityDockSigmob.xcframework"
  spec.libraries = "c++"
  spec.requires_arc  = true
  # Sigmob 官方要求 Other Linker Flags 增加 -ObjC，加载合并进静态库的 Category
  spec.user_target_xcconfig = { 'OTHER_LDFLAGS' => '$(inherited) -ObjC' }
end
