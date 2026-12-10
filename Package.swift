// swift-tools-version: 6.0

import PackageDescription

let reactHeaders: [Target.Dependency] = [
    .product(name: "ReactHeaders", package: "ReactNative"),
    .product(name: "ReactNativeHeaders", package: "ReactNative"),
    .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
]

// SwiftPM cannot mix Swift and Objective-C in one target, so they are built as two targets.
let package = Package(
    name: "pusher-websocket-react-native",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "pusher-websocket-react-native", targets: ["pusher-websocket-react-native-objc"]),
    ],
    // Paths are relative to the link React Native creates in the app's ios/build/generated/autolinking/libs.
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(url: "https://github.com/pusher/pusher-websocket-swift.git", .upToNextMinor(from: "10.1.10")),
    ],
    targets: [
        .target(
            name: "pusher_websocket_react_native",
            dependencies: [.product(name: "PusherSwift", package: "pusher-websocket-swift")] + reactHeaders,
            path: "ios",
            sources: ["PusherWebsocketReactNative.swift"],
            linkerSettings: [.linkedFramework("Network")]
        ),
        .target(
            name: "pusher-websocket-react-native-objc",
            dependencies: ["pusher_websocket_react_native"] + reactHeaders,
            path: "ios",
            sources: ["PusherWebsocketReactNative.m"],
            publicHeadersPath: "."
        ),
    ],
    swiftLanguageModes: [.v5]
)
