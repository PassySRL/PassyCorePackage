# PassyCore

PassyCore provides the Apple SDK services for Passy tenant configuration, smart keys, locations, and reservations. The `PassyCore` product includes the Core, Abstractions, Diagnostics, and Security XCFrameworks.

## Requirements

- iOS 15.6, Mac Catalyst 15.6, or watchOS 10.6 and later.
- SignalR is resolved by Swift Package Manager and is linked on iOS and Mac Catalyst. On watchOS, use the HTTP APIs and Core Bluetooth scanning. Realtime, hardware NFC, and iBeacon ranging are unavailable on watchOS.

## Install in Xcode

1. Choose **File → Add Package Dependencies** and paste the package URL from the release details.
2. Select the version for your integration and add the `PassyCore` product to your app target.
3. Use `import PassyCore` in Swift files that call the SDK.

Swift Package Manager downloads the XCFrameworks from the matching GitHub Release.

See the [integration guide](Documentation/Integration.md) for SDK setup and a location request.

## Release details

- Package URL `https://github.com/PassySRL/PassyCorePackage.git`
- SwiftPM version [1.0.57](https://github.com/PassySRL/PassyCorePackage/releases/tag/1.0.57)
