# Synerise React Native SDK (react-native-synerise-sdk) (2.1.0)

[![Platform](https://img.shields.io/badge/platform-iOS-orange.svg)](https://github.com/synerise/ios-sdk)
[![Platform](https://img.shields.io/badge/platform-Android-orange.svg)](https://github.com/synerise/android-sdk)
[![Languages](https://img.shields.io/badge/language-TypeScript%20%7C%20Java%20%7C%20Objective--C-orange.svg)](https://github.com/synerise/react-native-synerise-sdk)
[![npm](https://img.shields.io/npm/v/react-native-synerise-sdk.svg)](https://www.npmjs.com/package/react-native-synerise-sdk)
[![Synerise](https://img.shields.io/badge/www-synerise-green.svg)](https://synerise.com)
[![Documentation](https://img.shields.io/badge/docs-mobile%20sdk-brightgreen.svg)](https://hub.synerise.com/developers/mobile-sdk/)

---

## About
[Synerise](https://www.synerise.com) SDK wrapper for React Native.

## Documentation
Most up-to-date documentation is available at [Developer Guide - Mobile SDK](https://hub.synerise.com/developers/mobile-sdk).

## Requirements
* Access to workspace
* A Profile API Key
* Development environment configured - [React Native - Setting up the development environment](https://reactnative.dev/docs/environment-setup)

### Android
* Minimum Android SDK version - 21
* Supported targetSDKVersion - 33

### iOS
* Xcode 16 and iOS SDK 18
* Target deployment:
  * iOS 15.0+ for SDK versions 2.1.0 and higher
  * iOS 13.0+ for SDK versions 1.0.0 - 2.0.x
  * iOS 9.0+ for SDK versions lower than 1.0.0
* Valid architectures: arm64 devices and arm64, x86_64 simulators

## Installation

1. Install module by `npm`:

   ```bash
   npm install react-native-synerise-sdk --save
   ```
   
2. Install native dependencies via CocoaPods from your ios directory:

   ```bash
   pod install
   ```

3. Import Synerise SDK:

   ```javascript
   import { Synerise } from 'react-native-synerise-sdk';
   ```
   
### iOS

**Important:** CocoaPods trunk (the central CocoaPods repository) became read-only on December 2, 2026, so new versions of the native iOS SDK can't be published there. Since version 2.1.0, the plugin includes the native SDK (`SyneriseSDK.xcframework`) and doesn't download it from CocoaPods trunk.

React Native autolinking adds the plugin to your app target, so you don't need to change `ios/Podfile`. After you update the plugin, run `pod install` again. A plugin update brings the matching native SDK version, so you don't need to run `pod update`.

Don't add `pod 'SyneriseSDK'` to your app target in `ios/Podfile`. The plugin provides the framework. If your Podfile has this line, remove it.

#### Notification extensions

Notification extensions (Notification Service Extension, Notification Content Extension) need the SDK as their own dependency. In `ios/Podfile`, add the SDK included in the plugin to each extension target (use the target names from your project). If an extension target has `pod 'SyneriseSDK', '<version>'`, replace that line:

```ruby
target 'NotificationServiceExtension' do
  pod 'SyneriseSDK', :path => '../node_modules/react-native-synerise-sdk/ios'
end
```

Declare each extension target at the top level of `ios/Podfile`, not inside the app target. A target nested in the app target also gets the app's React Native pods. The path is relative to the `ios` directory: if `node_modules` is in a different place (for example, in a monorepo), change it.

The extension uses the same SDK version as the app, so you don't need to change this line after plugin updates. If a target still has `pod 'SyneriseSDK'` from CocoaPods trunk, `pod install` stops with an error that shows the line to use.

### Android

1. Add `implementation 'com.synerise.sdk.react:react-native-synerise-sdk:0.15.0'` as a dependency in your app's build.gradle file.

2. Add `RNSyneriseSdkPackage` to your list your packages in application's main class as shown below:

	```java
	@Override
	protected List<ReactPackage> getPackages() {
		@SuppressWarnings("UnnecessaryLocalVariable")
		List<ReactPackage> packages = new PackageList(this).getPackages();
		packages.add(new RNSyneriseSdkPackage(getApplication()));
	
		return packages;
	}
	```

## Initialization:

First of all, you need to initialize Synerise React Native SDK and provide `Profile API Key`.
  
To get `Profile API Key`, please sign in to your Synerise account and visit [https://app.synerise.com/settings/apikeys](https://app.synerise.com/settings/apikeys).
Then, generate new `API Key` for `Profile` audience.

```javascript
Synerise.Initializer()
	.withClientApiKey('YOUR_PROFILE_API_KEY')
	.init()
```

## Changelog
Changelog can be found [here](./CHANGELOG.md).

## Author
Synerise, developer@synerise.com. If you need support please feel free to contact us.