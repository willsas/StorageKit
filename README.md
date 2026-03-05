# StorageKit

Type-safe, composable storage utilities for Swift apps. StorageKit provides a unified API for persisting Codable values across multiple backends, plus a reactive property wrapper to keep your UI in sync.

- Unified interface via `StorageProvider` and `StorageKey`
- Ready-to-use providers: `UserDefaultsStorage`, `FileStorage`, `KeychainStorage`, and (optionally) `SwiftDataStorage`
- `@Persisted` property wrapper with a Combine publisher for simple, reactive state persistence
- Codable-first design with sensible defaults
- Great for apps and tests alike (supports in-memory SwiftData)

## Requirements
- Swift 6 (swift-tools-version: 6.0)
- iOS 15.0+, macOS 13.0+
- Optional SwiftData features require: iOS 17.0+, macOS 14.0+, tvOS 17.0+, watchOS 10.0+
- Xcode 15+ (SwiftData requires Xcode 15 or newer)

> Note: `SwiftDataStorage` is compiled conditionally with `#if canImport(SwiftData)` and is annotated with platform availability.

## Installation
### Swift Package Manager (SPM)
- In Xcode: File > Add Package Dependencies… and enter the repository URL for this package.
- Or add it to your `Package.swift`:

```swift
// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "YourApp",
    platforms: [
        .iOS(.v15), .macOS(.v13)
    ],
    dependencies: [
        // Replace the URL and version with your repository details
        .package(url: "https://github.com/willsas/StorageKit.git", from: "1.0.0")
    ],
    targets: [
        .target(
            name: "YourApp",
            dependencies: [
                .product(name: "StorageKit", package: "StorageKit")
            ]
        )
    ]
)
