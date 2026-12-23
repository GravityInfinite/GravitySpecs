#
#  Be sure to run `pod spec lint GravityDockAppLovin.podspec' to ensure this is a
#  valid spec and to remove all comments including this before submitting the spec.
#
#  To learn more about Podspec attributes see https://guides.cocoapods.org/syntax/podspec.html
#  To see working Podspecs in the CocoaPods repo see https://github.com/CocoaPods/Specs/
#

Pod::Spec.new do |spec|
  spec.name         = "GravityDockAppLovin"
  spec.version      = "13.7.1.1"
  spec.summary      = "AppLovin MAX 广告变现 SDK 的 GravityDock 适配模块。"
  spec.homepage     = "https://github.com/GravityInfinite/ios-dock-applovin"
  spec.license      = { :type => "MIT", :file => "LICENSE" }
  spec.author             = { "GravityEngine" => "pony@gravity-engine.com" }
  spec.source       = { :git => "https://github.com/GravityInfinite/ios-dock-applovin.git", :tag => spec.version.to_s }

  spec.platform     = :ios, "12.0"
  spec.swift_version = "5.0"
  spec.dependency 'GravityDockSDK', '>= 1.0.2'
  spec.dependency 'AppLovinSDK', '13.7.1'
  spec.vendored_frameworks = "GravityDockAppLovin.xcframework"
  spec.libraries = "c++"
  spec.requires_arc  = true
end
