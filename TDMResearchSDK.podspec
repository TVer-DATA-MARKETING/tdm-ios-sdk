Pod::Spec.new do |spec|
  spec.name = "TDMResearchSDK"
  spec.version = "1.0.1"
  spec.summary = "TDMResearchSDK"
  spec.description = "Tracking module for TVer DATA MARKETING."
  spec.homepage = "https://github.com/TVer-DATA-MARKETING/tdm-ios-sdk"
  spec.license = { :type => "MIT", :file => "LICENSE" }
  spec.authors = "TVer DATA MARKETING Inc."
  spec.source = { :git => "https://github.com/TVer-DATA-MARKETING/tdm-ios-sdk.git", :tag => spec.version.to_s }
  spec.ios.deployment_target = "9.0"
  spec.vendored_frameworks = "XCFramework/TDMResearchSDK.xcframework"
  spec.frameworks = "Foundation", "UIKit", "SystemConfiguration"
  spec.resource_bundles = {
    "TDMResearchSDKPrivacy" => "Resources/TDMResearchSDKPrivacy.bundle/PrivacyInfo.xcprivacy"
  }
end
