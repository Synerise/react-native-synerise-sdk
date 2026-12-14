require 'json'

package = JSON.parse(File.read('./package.json'))

Pod::Spec.new do |s|
  s.name          = package['name']
  s.version       = package['version']
  s.summary       = package['description']
  s.homepage      = "https://synerise.com"
  s.license       = { :type => "Apache License 2.0", :file => "LICENSE" }
  s.author        = { "Synerise" => "developer@synerise.com" }
  s.platform      = :ios, "15.0"
  s.source        = { :git => "https://github.com/Synerise/react-native-synerise-sdk", :tag => s.version.to_s }
  s.source_files  = "ios/ReactNativeSynerise/**/*.{h,m}"
  s.requires_arc  = true
  
  s.dependency "React"
  # Only one pod may vendor the xcframework: if the Podfile has the SyneriseSDK pod with :path (app extensions), depend on it.
  # Autolinking loads this podspec while the Podfile is loading, when Pod::Config#podfile would recurse.
  podfile = Pod::Config.instance.instance_variable_get(:@podfile)
  sdk_pod = podfile && podfile.dependencies.find { |d| d.name == 'SyneriseSDK' }
  if sdk_pod.nil?
    s.vendored_frameworks = "ios/Frameworks/SyneriseSDK.xcframework"
  elsif sdk_pod.external_source && sdk_pod.external_source[:path]
    s.dependency 'SyneriseSDK'
  else
    raise Pod::Informative, "react-native-synerise-sdk includes the SyneriseSDK framework. In your Podfile, replace `#{sdk_pod}` with: pod 'SyneriseSDK', :path => '../node_modules/react-native-synerise-sdk/ios'"
  end

end

  