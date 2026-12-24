# TradPlus Pangle Adapter Swift Package

Swift Package Manager support for the TradPlus Pangle adapter (15.21.0).

## Installation

```text
https://github.com/tradplus/TradPlusAdSDK-SPM-Pangle.git
```

```swift
.package(url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Pangle.git", .upToNextMinor(from: "15.21.0"))
```

Third-party dependency: Pangle Global `8.5.0-release.5` (SPM tag `8.5.0-release.5`). Minimum iOS 13 for Swift Package Manager.

## Notes

- In Xcode, select **Up to Next Minor Version** starting at `15.21.0` for this adapter and the main SDK.
- **Required:** add `$(inherited) -ObjC` to the app target's `Other Linker Flags` for both Debug and Release configurations.
- Adapter classes are discovered by name at runtime. Without `-ObjC`, the app may build successfully while adapter classes are omitted from the executable.
