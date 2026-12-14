# Changelog
All notable changes to this project will be documented in this file.

## [2.1.0] - 2026-12-10

IMPORTANT:
- [iOS] Minimum deployment target is changed to iOS 15.0 (required by the native iOS SDK 6.2.0). Xcode 27 does not support deployment targets lower than iOS 15.0, and from April 2027 the App Store will not accept apps with a deployment target lower than iOS 15.0. Set the deployment target of your app and its extensions to iOS 15.0 or higher (and `platform :ios` in `ios/Podfile`).
- [iOS] CocoaPods trunk became read-only on December 2, 2026. From this version, the native SDK comes with the plugin, not from CocoaPods trunk. If your `Podfile` declares `pod 'SyneriseSDK'`:
  - In the app target, remove it.
  - In notification extension targets, replace it with `pod 'SyneriseSDK', :path => '../node_modules/react-native-synerise-sdk/ios'`. Adjust the path if `node_modules` is in a different place (for example, in a monorepo).

See README or documentation for details.

### Changed
- [iOS] Update of the native iOS SDK to 6.2.0.
- [iOS] Increased time limits in the notification service extension, so that operations and network requests are more likely to complete on slow connections.
- [iOS] Optimization of the notification service extension processing.
- [iOS] Optimization of the in-app messaging module.
- Improvements to stability.


## [2.0.4] - 2026-12-01

### Fixed
- [iOS] Issue with in-app messages that are triggered by more than one event. After the in-app messaging data was read again (for example, after the application restart, sign-in or definitions refresh), only one random event trigger was kept for each campaign. The problem occurred since version 2.0.1.
- [iOS] Issue with inline in-app messages that are assigned to more than one placement. After the in-app messaging data was read again, only one random placement was kept for each campaign. The problem occurred since version 2.0.1.

### Changed
- Update of native SDK's dependencies.
- [iOS] Optimization of the in-app messaging module.
- Improvements to stability.


## [2.0.3] - 2026-11-17

### Fixed
- [iOS] Some potential issues with notification processing in `NotificationServiceExtension`.
- [iOS] Potential issue with downloading images when Simple Push campaign contains Rich Media (Carousel).
- [iOS] Potential issue that could have caused late availability of in-app component size returned by `SRInApp.getComponentSize()`.
- [iOS] Issue with re-authorizing anonymous tokens when the app was removed and installed again. The problem occurred since version 2.0.1.
- [iOS] `NotificationInfo` properties (`campaignHashId`, `campaignTitle`, `payload`) visibility to public. The problem occurred since version 2.0.1.
- [iOS] Issue with sending the control group event (`inApp.controlGroup`) for in-app messages with a global control group and a segment checked in real time. The event was sent to every client assigned to the global control group, even when the client did not match the campaign segment. The problem occurred since version 0.19.0.
- [iOS] Issue with displaying in-app messages that use global control groups when the backend did not recognize the client yet (for example, a new anonymous profile). The problem occurred since version 2.0.1.
- [iOS] Issue with missing additional parameters (`additionalParameters`) and the test message flag (`test_message`) in events of overlay in-app messages. The problem occurred since version 2.0.1.
- [iOS] Potential issue with in-app messaging database execute operations which caused crash when the SDK could not open persistent store for the database.
- [iOS] Potential issue with in-app messaging database when the application was launched in the background while the device was locked and the files were protected by Data Protection. The database is now opened again when protected data becomes available, without restarting the application.
- [iOS] Potential issue with high memory usage and long processing time on the main thread when the `screen.content` event was created for a large screen view response. The problem could cause a crash.
- [Android] Application-not-responding at launch caused by KeyStore work on the main thread (reported on Android 12, most often on Xiaomi devices).
- [Android] In-app messages not refreshing after `Synerise.Client.destroySession()`, `Synerise.Client.signOut()` and `Synerise.Client.regenerateUUID()`.

### Changed
- Update of native SDK's dependencies.
- [iOS] Optimization of the in-app messaging module.
- [Android] Consumer ProGuard/R8 rules of the native SDK were reduced to what the SDK actually needs. If your app relied on the SDK's rules to keep its own `Parcelable` models, enums, Gson models or `com.google.*` / `org.*` libraries, declare those rules in your own `proguard-rules.pro`.


## [2.0.2] - 2026-10-19

### Fixed
- [Android] Build failure on Gradle 9 (`Could not find method jcenter()`). The library no longer declares the removed JCenter repository.


## [2.0.1] - 2026-09-07

IMPORTANT:
- [iOS] Notification content extensions are no longer supported in Objective-C. Use Swift instead.

### Fixed
- `Synerise.Injector.inAppContext` is cleared when the API key changes, so context from a previous workspace is not passed.

### Added
- We added inline in-app messages. It's a new in-app type rendered inside your own layout instead of over it.
- `InlineInAppView` component to place and render inline in-app messages in the host app. It takes the `placementKey` prop (and optional `identifier` and `style` props).
- `InlineInAppView` callback props for controlling the state and handling the component lifecycle: `onLoaded(data)`, `onUpdated(data)`, `onFailed(data, error)`, `onRemove(data)`, `onSizeChanged(data, size)`, and `onProcessingStarted()`.
- `InlineInAppView` ref methods (`InlineInAppViewHandle`): `render()`, `release()`, `isRendered()`, and `getData()`.
- `Synerise.Injector.setInlineInAppMessageListener(listener)` method to set a listener for inline in-app message campaigns.
- `IInlineInAppMessageListener` interface for handling inline in-app message campaigns. It's analogous to `IInjectorInAppMessageListener`, but handles inline in-app messages. It provides the `onInlineInAppAvailable(view, data)` callback, invoked when the SDK creates an inline in-app message view on its own (for example, for a campaign triggered by an event) and hands it over as a ready-to-place React element, and the optional `onOpenUrl(data, url)`, `onDeepLink(data, deepLink)`, `onCustomAction(data, name, parameters)`, and `onCustomMethod(data, name, parameters, completion)` callbacks. The `completion` is the same `InAppCustomMethodCompletion` used by `IInjectorInAppMessageListener`.
- `InlineInAppMessageData` model with the `campaignHash`, `variantIdentifier`, `placementKey`, `additionalParameters`, and `isTest` properties.
- `InlineInAppSize` model with the `width`, `height`, `widthPx`, `heightPx`, `widthScreenRatio`, and `heightScreenRatio` properties.
- `SyneriseSource.InlineInAppMessage` value. It is passed to `IInjectorListener.onOpenUrl(url, source)` and `IInjectorListener.onDeepLink(deepLink, source)` for actions from inline in-app messages.
- `InAppContextKey` enum with well-known keys of `Synerise.Injector.inAppContext` (`InAppContextKey.JinjavaContext`).
- `SRInApp.setComponentSize(width, height)` method to the JS interface in the in-app messaging module. This method allows reporting the content size to change the component view size in the host app.
- `SRInApp.getComponentSize()` method to the JS interface in the in-app messaging module. This method allows getting the current size of the component view containing the web view with the in-app message.

### Changed
- Improvements to stability.


## [1.10.1] - 2026-09-03

### Fixed
- Issue with the `finalUnitPrice`, `regularUnitPrice`, and `discountedUnitPrice` parameters in cart events (`ProductAddedToCartEvent`, `ProductRemovedFromCartEvent`). These parameters were missing in the event payload.


## [1.10.0] - 2026-07-28

### Fixed
- [iOS] Issue with invoking helper methods for notifications (for example, `Synerise.isSyneriseNotification(_:)`) in notification service and content extensions.
- [iOS] Issue that could have caused problems with re-authorizing anonymous tokens when the app was removed and installed again. The problem occurred since version 5.12.1.
- [Android] Memory leak according to: https://github.com/Synerise/android-sdk/issues/18
- [Android] `java.util.ConcurrentModificationException` inside `AutoTrackerActivityFollower`
- [Android] issue with blocking inapps queue when changing darkMode. Inapp is still closing but it is sending `inapp.discard` event and the inapp queue is not blocked any more.
- [Android] concurrency problem with `SRInApp.internalMethods`

### Added
- `Client/destroySession` method available in the `SRInApp.internalMethod` method in the JS interface in the in-app messaging module. This method is equivalent to the `Client.destroySession` method in in-app messaging.
- `Synerise.Injector.inAppContext` property to set the context for use in JS interface in the in-app messaging module.
- `Synerise.Injector.notifyInAppContextChange()` method to trigger JS interface callback function in the in-app messaging module (`SRInApp.onContextFromApp(context)`).
- `SRInApp.onContextFromApp(context)` callback function to JS interface in the in-app messaging module. This callback function allows notifying about the context change after `Injector.notifyInAppContextChange()` is invoked.  
- `SRInApp.getContextFromApp()` method to JS interface in the in-app messaging module. This method allows to get the context from the host app available in JS interface in the in-app messaging module.
- `SRInApp.handleCustomMethod(name, params, timeoutMs)` method to JS interface in the in-app messaging module. This method allows communicating with your host app.
- `onCustomMethod(data, name, parameters, completion:)` callback method to `IInjectorInAppMessageListener`. This method is invoked when the JS interface of the in-app messaging module invokes the `SRInApp.handleCustomMethod(name, params, timeoutMs)` method. Notice, that it is required to invoke `completion.success(result)` or `completion.failure(errorMessage)` to resolve the pending in-app message JS Promise.
- More debug logs.

### Removed
- [iOS] Client recovery mechanism that allowed recovering an UUID for an anonymous client after the app was reinstalled while the client was logged in.

To learn how to use the new methods and properties, see https://hub.synerise.com/docs/campaign/in-app-messages/creating-inapp-templates/creating-inapp-template#receive-context-from-the-application


## [1.9.0] - 2026-04-08

### Fixed
- [Android] ANR issues: key generation on main thread, possible ANR when creating WorkerManager and when getting definitions during push registration.
- [Android] Crash when dismissing in-app dialog after Activity destruction.
- [Android] Token refresh retry mechanism now clears cached errors to prevent poisoning subsequent retry attempts.
- [iOS] Potential issue that could have caused a freeze in rare cases when use `Synerise.Settings.sdk.doNotTrack`.
- [iOS] Issue that could have caused crash during SDK reinitialization.
- [iOS] Potential issues with mapping event triggers in in-app messaging.

### Added
- The `presentOnly` property in `PromotionsApiQuery` model to set a param that indicates if only currently active promotions should be returned.

### Changed
- [iOS] Management token optimalizations.
- Improvements to stability.


## [1.8.0] - 2026-02-20

### Fixed
- [Android] Samsung issue with client.applicationStarted. Event was not sent properly due to wrong state of runningProcess on Samsung only.
- [Android] Issue with mapping errors from promotions. Now it should correctly map to ApiErrorBody.
- [Android] Issue with double OnDismissed callbacks in OnInAppListener.

### Added
- `SRInApp.getItem`, `SRInApp.setItem`, `SRInApp.removeItem` and `SRInApp.clear` methods to the JS interface in the in-app messaging module, allowing you to manage storage for the in-app message scoped to the current client context. You can read more in the documentation.


## [1.7.0] - 2026-01-08

### Fixed
- [iOS] Optimization of the registration for push notifications process. The cache for that request is more efficient.

### Added
- We added a new `Synerise.Promotions.activatePromotion(options:onSuccess:onError:)` method. It's analogous to `Synerise.Promotions.activatePromotionByUUID(uuid:onSuccess:onError:)` and `Synerise.Promotions.activatePromotionByCode(code:onSuccess:onError:)`. The new method activates the promotion that is defined for the provided options and fetches the promotion as a response.
- The `includeVouchers` property in `PromotionsApiQuery` model to set a param that indicates if the promotion should contain vouchers.
- The `checkGlobalActivationLimits` property in `PromotionsApiQuery` model to set param that checks if the promotion is available considering how many times it was activated.
- The `vouchers` property in `Promotion` model that contains vouchers as an array with the `PromotionVoucherData` models.
- `PromotionVoucherData` model representing a voucher that can be included in the `Promotion` model.
- `DigitalCashback` in `PromotionDiscountType` enumeration type.

### Changed
- Improvements to stability.


## [1.6.4] - 2025-12-22

### Fixed
- [iOS] Potential issue with the `Synerise.notifications.handleNotification(payload:actionIdentifier)` method when using the new React Native architecture.

### Changed
- Improvements to stability.


## [1.6.3] - 2025-12-15

### Fixed
- [iOS] Potential issue with `INotificationsListener` listener when the application is built with new React Native architecture.
- [iOS] Some potential issues with notification processing in `NotificationServiceExtension`.
- [iOS] Potential issue with the incorrect anonymous session after app reinstall.
- [iOS] Potential issues with synchronizing data for shared storage when data was deleted.
- [iOS] Potential issue with destroying a session after a manual API key change (`Synerise.Settings.sdk.shouldDestroySessionOnApiKeyChange` on `true`).
- [iOS] Potential issues with authentication requests with a slow internet connection.
- [iOS] Issue that could have caused a freeze when deleting an account.
- [iOS] Issue with invoking client sign-out state twice in `IClientStateChangeListener` when there is sign out from the `SIGN_OUT` SDK command by silent notification.

### Changed
- Improvements to stability.


## [1.6.2] - 2025-12-04

### Fixed
- [iOS] Issue that could have caused crash in the SDK initialization with predefined settings.

### Changed
- Improvements to stability.


## [1.6.1] - 2025-11-24

### Fixed
- [iOS] Issue with the `sortParamerters` key of the `Promotions/getPromotions` input when using the `SRInApp.internalMethod` method in the JS interface in the in-app messaging module. It was not mapped correctly.
- [iOS] Issue that could have caused crash in the SDK reinitialization.
- [iOS] Some potential issues with notification processing in `NotificationServiceExtension`.
- [iOS] Issue with mapping `descriptionText` property in `Promotion` model.

### Changed
- Improvements to stability.


## [1.6.0] - 2025-10-29

### Fixed
- [iOS] Potential issues with registering and updating accounts (also with Simple Authentication) when the `sex` property was set to `ClientSex.NotSpecified`. This caused a `Bad Request` error. The problem occurred since version 1.4.0.
- [iOS] Issue with the `sex` property in the `ClientAccountUpdateContext` model. It could not be updated. The problem occurred since version 1.4.0.
- [iOS] Issue with the `agreements` property while registering, authenticating, and updating accounts (also with Simple Authentication). The property could not be updated. The problem occurred since version 1.4.0.

### Added
- The `Synerise.Content.generateBrickworks(apiQuery:onSuccess:onError)` method. The new method generates a Brickworks record for the parameters provided in the query object.

### Changed
- Update of native SDK's dependencies.
- Improvements to stability.


## [1.5.0] - 2025-10-15

!!! THIS VERSION HAS POTENTIAL ISSUES WITH MANAGING ACCOUNT. USE VERSION 1.6.0 !!!

### Added
- The `Synerise.Injector.closeInAppMessage(campaignHash:)` method to programmaticaly close a currently opened inapp from the application.


## [1.4.0] - 2025-09-25

!!! THIS VERSION HAS POTENTIAL ISSUES WITH MANAGING ACCOUNT. USE VERSION 1.6.0 !!!

### Added
- `SRInApp.internalMethod` method to JS interface in the in-app messaging module. This method allows to invoke the native SDK method from predefined methods. You can read more in the documentation about available methods and params you may use. 
- `SRInApp.resize` method to the JS interface in the in-app messaging module, allowing you resize an in-app message. You can read more in the documentation.
- `SRInApp.getDeviceData` method to the JS interface in the in-app messaging module. This method allows fetching device info (operating system, if dark mode is enabled, etc.). You can read more in the documentation.
- Support for camera permissions inside inApp. Please note that before showing the InApp you have to be sure that application has got camera permission.


## [1.3.4] - 2025-09-01

### Fixed
- [Android] Issue with anonymous login after doNotTrack update.

### Changed
- Update of native SDK's dependencies.


## [1.3.3] - 2025-08-28

### Fixed
- The issue which was causing `onRegistrationRequired` to be not called on every start.

### Changed
- Update of native SDK's dependencies.


## [1.3.2] - 2025-07-28

### Fixed
- `Attributes` class (used in `UpdateAccount` and `UpdateBasicAccount`) from now will support any Object not just String.

### Changed
- Upgraded version of `com.facebook.fresco:fresco` to 3.4.0


## [1.3.1] - 2025-07-14

### Fixed
- [iOS] The issue with vouchers api methods.
- [iOS] Potential issues with URL and deeplink actions when the delegate is set after SDK initialization.


## [1.3.0] - 2025-06-18

### Fixed
- [iOS] InAppMessage deeplink action.
- [iOS] Some potential issues with notification processing in NotificationServiceExtension.

### Changed
- Properties in `Promotion` model: `currentRedeemedQuantity`, `currentRedeemLimit`, `activationCounter`, `possibleRedeems`, `requireRedeemedPoints` and `discountValue` are nullable now.

### Added
- `Synerise.śettings.sdk.doNotTrack` option to fully disable tracking customer's activity in SDK. When enabled, the SDK stops sending tracking events and replaces the UUID with a random one, preventing profile creation and blocking some functionalities (e.g. authentication).


## [1.2.0] - 2025-05-13

### Added
- `params` property in `DocumentApiQuery` model to set custom params for fetching Documents.
- `params` property in `ScreenViewApiQuery` model to set custom params for fetching Screen Views.


## [1.1.1] - 2025-04-18
 
### Fixed
- Changed the name of `RNNotifications` class to `RNSyneriseNotifications` to avoid name conflicts with some popular plugins for React Native.


## [1.1.0] - 2025-04-15

### Fixed
- [Android] Empty payload in NotificationInfo after clicking on push.

### Added
- In-app campaigns can now use the safe area of the screen, allowing you to display full-screen in-app messages. This option is called "Safe area" in the "Display type" option group in the campaign creator. If switched on, it allows the in-app message to extend into system UI. If switched off, it avoids system bars, notches, and other UI elements.


## [1.0.1] - 2025-04-01

### Fixed
- [iOS] `campaignId`, `schema`, `slug`, `uuid` properties mapping in `RecommendationResponse` object.

### Changed
- Improvements to stability.


## [1.0.0] - 2025-03-10 - REMOVED

IMPORTANT:
- This major version is NOT backwards compatible.
- Update of native SDK's dependencies to 6.0.0 (Android) and 5.0.0 (iOS).
- [iOS] Support for older iOS versions ends. Minimum deployment target is changed to iOS 13.
- [iOS] Bitcode is not supported in SDK version 5.0.0 and higher. Xcode ignores bitcode.

### Added
- `appVersion` parameter for `client.applicationStarted` event. It is the same as `version`. `version` is deprecated.
- `sdkPreviousVersion` parameter for `client.applicationStarted` event. It is the version of the SDK before the current version in the application.

### Removed
- `Synerise.Client.authenticateByOAuth(accessToken:context:onSuccess:onError:)` method. You should use the`Synerise.Client.authenticate(token:provider:context:onSuccess:onError:)` method.
- `Synerise.Client.authenticateByOAuthIfRegistered(accessToken:context:onSuccess:onError:)` method. You should use the `Synerise.Client.authenticate(token:provider:context:onSuccess:onError:)` method.
- `Synerise.Client.authenticateByFacebook(facebookToken:context:onSuccess:onError:)` method. You should use the `Synerise.Client.authenticate(token:provider:context:onSuccess:onError:)` method.
- `Synerise.Client.authenticateByFacebookIfRegistered(facebookToken:context:onSuccess:onError:)` method. You should use the `Synerise.Client.authenticate(token:provider:context:onSuccess:onError:)` method.
- `Synerise.Client.authenticateByAppleSignIn(identityToken:context:onSuccess:onError:)` method. You should use the `Synerise.Client.authenticate(token:provider:context:onSuccess:onError:)` method.
- `Synerise.Client.authenticateByAppleSignInIfRegistered(identityToken:context:onSuccess:onError:)` method. You should use the `Synerise.Client.authenticate(token:provider:context:onSuccess:onError:)` method.
- `Synerise.Client.deleteAccountByOAuth(accessToken:onSuccess:onError:)` method. You should use the `Synerise.Client.deleteAccountByIdentityProvider(clientAuthFactor:clientIdentityProvider:authID:onSuccess:onError:)` method.
- `Synerise.Client.deleteAccountByFacebook(facebookToken:onSuccess:onError:)` method. You should use the `Synerise.Client.deleteAccountByIdentityProvider(clientAuthFactor:clientIdentityProvider:authID:onSuccess:onError:)` method.
- `Synerise.Client.deleteAccountByAppleSignIn(identityToken:onSuccess:onError:)` method. You should use the `Synerise.Client.deleteAccountByIdentityProvider(clientAuthFactor:clientIdentityProvider:authID:onSuccess:onError:)` method.
- `IInjectorWalkthroughListener` for handling actions from Walkthrough campaigns.
- `IInjectorBannerListener` for handling actions from Banner campaigns.
- `Synerise.Content.getDocument(slug:onSuccess:onError:)` method. You should use `Synerise.Content.generateDocument(slug:onSuccess:onError:)` method.
- `Synerise.Content.getDocuments(apiQuery:onSuccess:onError:)` method.
- `Synerise.Content.getRecommendations(options:onSuccess:onError:)` method.
- `Synerise.Content.getScreenView(onSuccess:onError:)` method and correlated models (`ScreenViewResponse`, `ScreenViewAudience`). You should use the `Synerise.Content.generateScreenView(feedSlug:onSuccess:onError:)` or the `Synerise.Content.generateScreenViewWithApiQuery(apiQuery:onSuccess:onError:)` method.
- `Synerise.Notifications.isSyneriseBanner(payload:)`
- `Synerise.Injector.getWalkthrough()` method.
- `Synerise.Injector.showWalkthrough()` method.
- `Synerise.Injector.isWalkthroughLoaded()` method.
- `Synerise.Injector.isLoadedWalkthroughUnique()` method.
- `Synerise.Injector.getPushes(success:failure:)` method.
- [iOS] `deviceID` parameter from `client.applicationStarted` event. It was redundant with the `deviceId` parameter.

### Changed
- Synerise initialization builder method `withClientApiKey(clientApiKey:)` to `withApiKey(apiKey:)`.
- `Synerise.changeClientApiKey(clientApiKey:config:)` to `Synerise.changeApiKey(apiKey:config:)`.
- `Synerise.Client.activateAccount(email:onSuccess:onError:)` to `Synerise.Client.requestAccountActivation(email:onSuccess:onError:)`.
- `Synerise.Client.confirmAccount(token:onSuccess:onError:)` to `Synerise.Client.confirmAccountActivation(token:onSuccess:onError:)`.
- `TokenOrigin.oauth` enum value changed to `TokenOrigin.OAuth`.
- Improvements to stability.


## [0.24.3] - 2024-11-12

### Fixed
- [iOS] Potential issues with checking if the app is launched in the background. The SDK set the background mode to true on `UIScene` and SwiftUI based apps. It could cause the app to freeze.


## [0.24.2] - 2024-10-15

### Fixed
- [iOS] Optimization of the registration for push notifications process. The cache for that request was erroneously removed in version 4.23.0 of the native SDK.


## [0.24.1] - 2024-10-14

### Fixed
- [Android] workManager npe - for android api lower than 24

### Changed
- Update of native SDK's dependencies.


## [0.24.0] - 2024-10-07

### Fixed
- [iOS] Some potential issues with possible database corruption.
- [Android] Notification callback issue when app was in foreground.

### Added
- `Synerise.Settings.inAppMessaging.contentBaseUrl` option in settings to let you set the base URL to use for all relative URLs in an in-app message's creation.
- `Synerise.Client.updateAccountBasicInformation(context, onSuccess, onError)` method. The new method updates anonymous users.
- `ClientAccountUpdateBasicInformationContext` model correlated with the new `Synerise.Client.updateAccountBasicInformation(context, onSuccess, onError)` method.

### Changed
- [Android] Fresco library is now updated to 3.2.0.
- Optimization of the In-app messaging module (variants are no longer assigned once more when the profile's UUID changes).
- Improvements to stability.


## [0.23.1] - 2024-09-16

### Fixed
- [Android] Null pointer exception while launching callback from push notification in some cases.


## [0.23.0] - 2024-08-05

### Fixed
- [iOS] Potential issue with slow SDK initialization.
- [iOS] Potential issues with Simple Authentication requests.

### Added
- We added new parameters to the push.click event: `clickSource`, `actionType`, `url` and `actionButtonTitle`.

### Changed
- Update of native SDK's dependencies.


## [0.22.0] - 2024-07-16

IMPORTANT: 
The SDK version 0.21.0 has been omitted for technical reasons.

### Added
- We added a`testDelivery` and `journeyId` parameters to tracked notification events (`push.view`, `push.click`, and so on). It describes if the notification was sent as a test notification from a campaign.
- We added a new `Synerise.content.generateDocumentWithApiQuery(apiQuery, onSuccess, onError)` method. It is analogous to `Synerise.content.generateDocument(slug:onSuccess:onError:)`, but can contain more context parameters provided in a query object.
- We added a new `Content.generateScreenViewWithApiQuery(apiQuery, onSuccess, onError)` method. It is analogous to `Synerise.content.generateScreenView(feedSlug:onSuccess:onError:)`, but can contain more context parameters provided in a query object.
- Anchors from Drag & Drop Builder in the In-App editor are interpreted as URL or as deeplink depending on the value.

### Changed
- We added validation of reserved parameters in events. Now, if a parameter is forbidden, it is removed from the parameters and a log is printed.
- Stability improvements.
- Update of native SDK's dependencies.

## [0.20.0] - 2024-06-02

### Fixed
- [iOS] Some potential issues with retrieving system push consent by the SDK. The SDK set the constent to false when the general consent for the application was enabled, but at least one of the following options was disabled: alerts, sounds, badges.

### Added
- `Synerise.Settings.tracker.eventsTriggeringFlush` option in settings to let you set the list of event actions which will trigger instant sending of all events in the queue. The default array contains only push event's actions.

### Changed
- All events connected with push campaigns will flush the queue and send events immediately.
- Improvements to push notifications registration.
- Stability improvements.
- Update of native SDK's dependencies.


## [0.19.0] - 2024-04-09

### Fixed
- [Android] Deeplink action when clicking on push notification will directly open in app instead of prompt between app/browser. We set packageName to intent.
- [Android] Updated proguard rules for  joda.time, retrofit and gson.
- [iOS] Some potential issues with notification processing in `NotificationServiceExtension`.
- [iOS] Issue with non-scrolling in-app messages.

### Added
- Global Control Group support for in-app messages. From now on, you can use this feature in in-app messaging communication. This lets you take your marketing efforts to the next level and provides a solid foundation for accurate measurement of campaign effectiveness. Read more at https://hub.synerise.com/docs/settings/configuration/global-control-group/.
- [iOS] `Synerise.Settings.sdk.localizable` option in settings to let you localize some strings displayed by the SDK.

### Changed
- Improved mechanism for checking capping in in-app messages. The number of views no longer resets when the account's UUID changes.
- The delegate method `snr_registerForPushNotificationsIsNeeded()` is invoked when the SDK is initialized completely.
- When the `Client.registerForPush(registrationToken:mobilePushAgreement:success:failure:)` method fails, it invokes the `snr_registerForPushNotificationsIsNeeded()` delegate method after a short delay.
- `clientId` property in the `Token` model.
- Update of native SDK's dependencies.


## [0.18.0] - 2024-01-16

IMPORTANT: 
Due to changes in the handling of actions for URLs and deep links in Synerise campaigns, we strongly recommend comparing your configuration with the SDK documentation. Review the changes from the previous SDK version integrated into your application here: 
https://hub.synerise.com//developers/mobile-sdk/campaigns/action-handling/

### Changed
- Changes in handling actions from campaigns (read important note above).
- Update of native SDK's dependencies.


## [0.17.0] - 2023-12-05

### Fixed
- [iOS] Issue with location of some SDK files in the Documents directory. The old location caused the SDK files to be visible in the shared documents directory if the host application file sharing was enabled.
- [iOS] Potential issue with native notification buttons when Simple Push campaign contained Rich Media (Single Media) or had a custom notification category identifier.

### Added
- We added a new `Synerise.Content.generateDocument(slug:onSuccess:onError:)` method. It's analogous to `Synerise.Content.getDocument(slug:onSuccess:onError:)`. The old method is deprecated. The new method generates the document that is defined for the provided slug.
- We added a new `Synerise.Content.getRecommendationsV2(options:onSuccess:onError:)` method. It's analogous to `Synerise.Content.getRecommendations(options:onSuccess:onError:)`. The old method is deprecated. The new method gets recommendations that are defined for the options provided.
- We added a new `Synerise.Content.generateScreenView(feedSlug:onSuccess:onError:)` method. It's analogous to `Synerise.Content.getScreenView(onSuccess:onError:)`. The old method is deprecated. The new method generates a customer's highest-priority screen view campaign that is defined for the provided slug.
- We added models correlating with new methods: `ScreenView`, `Document`.

### Changed
- `Synerise.Content.getDocument(slug:onSuccess:onError:)` is deprecated now.
- `Synerise.Content.getDocuments(apiQuery:onSuccess:onError:)` is deprecated now.
- `Synerise.Content.getRecommendations(options:onSuccess:onError:)` is deprecated now.
- `Synerise.Content.getScreenView(onSuccess:onError:)` is deprecated now.
- Update of native SDK's dependencies.


## [0.16.0] - 2023-10-30

### Added
- `Synerise.Settings.inAppMessaging.shouldSendInAppCappingEvent` option in settings to enable or disable sending inApp.capping event by the SDK.

### Changed
- Update of native SDK's dependencies.
- Improvements to stability.

## [0.15.0] - 2023-08-11

### Added
- New authentication mechanism - Simple Authentication. It allows identification of customers without implementing more complicated processes such as RaaS, OAuth, or authenticating by third party services, for example Facebook or Apple. Simple Authentication needs only two methods - `Synerise.Client.simpleAuthentication(data:authID:onSuccess:onError:)` to recognize a customer and `Synerise.Client.isSignedInViaSimpleAuthentication()` to check if the customer is signed in and uses the Simple Authentication feature. The `Synerise.Client.signOut()` method and similar methods are a common way to sign out and clear the user context.

### Changed
- We changed nullability of `mobileAgreements` parameter in a `Synerise.Notifications.registerForPush(registrationToken:success:failure:)` method. It doesn't require the`mobilePushAgreement` parameter (it can be null) and thanks to that, it doesn't update the customer in the database.
- Update of native SDK's dependencies.


## [0.14.0] - 2023-06-15

### Fixed
- `Synerise.isInitialized` method checks native and javascript module if it is completely initialized.

### Added
- We added a new `Client.signOut(mode:fromAllDevices:onSuccess:onError:)` method. It is analogous to Client.signOut(mode:). It is an asynchronous method and notifies the backend that the client is signed out and determines if all other devices should be signed out too. Remember, signOutWithSessionDestroy mode clears the anonymous session and regenerates the client UUID. The `Client.signOut(mode:)` method is removed now.
- TSDoc code documentation in modules for better syntax promting.

### Changed
- `Client.deleteAccount(password:onSuccess:onError:)` is deprecated now.
- `Client.deleteAccountByOAuth(accessToken:onSuccess:onError)` is deprecated now.
- `Client.deleteAccountByFacebook(facebookToken:onSuccess:onError)` is deprecated now.
- Update of native SDK's dependencies.
- Improvements to stability.


## [0.13.0] - 2023-05-19

### Fixed
- [iOS] `PromotionImage` property mapping in `Promotion` object.

### Changed
- `RecommendationSeenEvent` and `RecommendationClickEvent` have new constructors, same as parent `RecommendationViewEvent` class before.
- Update of native SDK's dependencies.
- Improvements to stability.

### Added
- `RecommendationViewEvent` class.


## [0.12.0] - 2023-03-27

### Fixed
- Voucher objects mapping.

### Changed
- `Token` object structure.
- Update of native SDK's dependencies.
- Improvements to stability.

### Added
- In-app messaging support.

### Removed
- `Injector.fetchBanners` method.
- `Injector.getBanners` method.
- `Injector.showBanner` method.


## [0.11.0] - 2023-02-07

### Fixed
- [Android] Fix initialization with custom url.

### Changed
- Update of native SDK's dependencies.
- Improvements to stability.


## [0.10.5] - 2022-07-26

### Fixed
- Fix issue with `ClientAgreements` model with conversion for native modules communication.


## [0.10.4] - 2022-07-15

### Fixed
- [Android] Fix issue with push notification click tracker.


## [0.10.3] - 2022-06-17

### Fixed
- [iOS] Potential issue with sending push.view events in notification services.
- [iOS] Some clients have issue with correct value of sdkVersion in AppStarted event, which propably occurs depending to project settings. We have changed it to save hardcoded value so it will solve those issues permanently.

### Changed
- Update of native SDK's dependencies.


## [0.10.2] - 2022-04-27

### Changed
- Update of native SDK's dependencies.


## [0.10.1] - 2022-03-01

### Fixed
- [Android] Added action_view intent for deeplinks on Android.
- [iOS] Notification category collision when Simple Push campaign contains configured buttons and Rich Media (Single Image).

### Changed
- Update of native SDK's dependencies.


## [0.10.0] - 2022-02-15

### Added
- React Native Reload support.
- [iOS] Notification responses (tap on push, push buttons etc.) are supported now.

### Changed
- Update of native SDK's dependencies.


## [0.9.19] - 2021-11-03

### Added
- `Client.signInConditionally` method.
- `Client.authenticate` method.
- `Client.authenticateConditionally` method.
- `Client.requestAccountActivationByPin` method.
- `Client.confirmAccountActivationByPin` method.
- `Promotions.activatePromotionsBatch` method.
- `Promotions.deactivatePromotionsBatch` method.
- Client State Change listener in `Synerise.Client` module.
- Promotion models update.

### Changed
- Update of native SDK's dependencies.
- Improvements to stability.


## [0.9.18] - 2021-04-13

### Added
- `Content.getScreenView` method.

### Changed
- `Client.requestEmailChange` method.
- Support for Recommendations v2.
- Update of native SDK's.
- Improvements to stability.


## [0.9.17] - 2021-02-16

### Changed
- Update of native SDK's.
- Improvements to stability.


## [0.9.16] - 2020-12-11

### Changed
- Improvements to stability.


## [0.9.15] - 2020-12-10

### Added

- Information about device root is moved to AppStarted event.
- New option to set whether events should be sent when server time synchronization has failed - `Synerise.Settings.tracker.isBackendTimeSyncRequired`.
- `Client.deleteAccountByIdentityProvider` method.

## [0.9.14] - 2020-10-15

### Added

- Support for encrypted notifications (enabled by `Synerise.Settings.notifications.encryption`). [1]

[1] Please read full documentation:
iOS: https://help.synerise.com/developers/ios-sdk/configure-notifications/#configuring-notification-encryption
Android: https://help.synerise.com/developers/android-sdk/configure-notifications/#configuring-notification-encryption


## [0.9.13] - 2020-07-09

### Fixed

- CocoaPods config files.


## [0.9.12] - 2020-07-09

### Added

- `Synerise.Client.authenticateByAppleSignIn` method.
- `Synerise.Client.authenticateByAppleSignInIfRegistered` method.
- `Synerise.Injector.authenticateByOAuthIfRegistered` method.
- `Synerise.Injector.deleteAccountByOAuth` method.
- `Synerise.Injector.deleteAccountByAppleSignIn` method.
- `Synerise.Settings.sdk.shouldDestroySessionOnApiKeyChange` option in settings.

## [0.9.11] - 2020-05-18

### Added

- `Synerise.Injector.fetchBanners` method.
- `Synerise.Injector.getBanners` method.
- `Synerise.Injector.setShouldBannerPresentFlag` method.

## [0.9.10] - 2020-04-23

### Added

- `Synerise.Content` module.
- `Synerise.Client.destroySession` method.
- `Synerise.Client.regenerateUUIDWithClientIdentifier` method.

## [0.9.9] - 2020-03-24

### Fixed

- parsing custom parameters by event constructor on iOS.

## [0.9.8] - 2020-03-04

### Fixed

- `Synerise.Settings` module issues.

## [0.9.7] - 2020-03-02

### Added

- OAuth/Facebook authentication.
- Walkthrough campaign.
- Walkthrough listener in `Synerise.Injector` module.
- `Synerise.Settings.injector.automatic` option in settings.
- Vouchers methods in `Synerise.Promotions` module.
- `Synerise.changeClientApiKey` method.

### Changed

- Prevention from SDK initializing multiple times (react native fast refresh).

### Removed

- Tags removed from some models (`ClientAccountUpdateContext`, `ClientAccountRegisterContext`).

## [0.9.6] - 2019-12-05

### Added

- `Synerise.Notifications` module.
- `Synerise.Promotions` module.
- Campaigns (Simple Push, Banner, Mandatory Update).
- Settings for campaigns.
- Handling URL and DeepLink actions from campaigns.

### Changed

- Synerise initialization (`Synerise.onReady` and `Synerise.onError` callbacks).

## [0.9.5] - 2019-11-08

### Fixed

- CocoaPods podspec file.

## [0.9.4] - 2019-11-08

### Fixed

- CocoaPods podspec file path.

## [0.9.3] - 2019-11-08

### Fixed

- npm package structure

## [0.9.2] - 2019-11-08

### Added

- ios/android native modules.

## [0.9.1] - 2019-11-08

### Added

- README to npm package.

### Fixed

- iOS Deployment Target to 9.0.

## [0.9.0] - 2019-11-08

The first version of `react-native-synerise-sdk` module
