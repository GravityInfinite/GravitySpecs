#
#  Be sure to run `pod spec lint GravityDockAppsFlyer.podspec' to ensure this is a
#  valid spec and to remove all comments including this before submitting the spec.
#
#  To learn more about Podspec attributes see https://guides.cocoapods.org/syntax/podspec.html
#  To see working Podspecs in the CocoaPods repo see https://github.com/CocoaPods/Specs/
#

Pod::Spec.new do |spec|
  spec.name         = "GravityDockAppsFlyer"
  spec.version      = "7.0.4.1"
  spec.summary      = "用于广告效果归因和事件统计的一站式SDK。"
  spec.description  = <<-DESC
  引力引擎 SDK 通过 AppsFlyer 记录归因、事件与广告收入，辅助广告效果分析和商业决策。
                   DESC
  spec.homepage     = "https://github.com/GravityInfinite/ios-dock-appsflyer"
  spec.license      = { :type => "MIT", :file => "LICENSE" }
  spec.author             = { "GravityEngine" => "pony@gravity-engine.com" }
  spec.source       = { :git => "https://github.com/GravityInfinite/ios-dock-appsflyer.git", :tag => spec.version.to_s }

  spec.platform     = :ios, "12.0"
  spec.swift_version = "5.0"
  spec.dependency 'GravityDockSDK', '>= 1.0.2'
  spec.dependency 'AppsFlyerFramework', '~> 7.0.4'
  spec.vendored_frameworks = "GravityDockAppsFlyer.xcframework"
  spec.libraries = "c++"
  spec.requires_arc  = true
end
