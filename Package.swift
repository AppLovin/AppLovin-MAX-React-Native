// swift-tools-version: 6.0
import PackageDescription

// React Native's SwiftPM autolinker (React Native 0.88 or later) resolves this package through the
// symlink <app>/ios/build/generated/autolinking/libs/react-native-applovin-max. The local package
// paths below are relative to that symlink, not to the directory in node_modules.
//
// The package and product name must be the name in swiftpmConfig in package.json, which the
// autolinker reads.
let package = Package(
    name: "react-native-applovin-max",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "react-native-applovin-max", targets: ["react-native-applovin-max"])
    ],
    dependencies: [
        // React Native's headers, and the generated code of the app
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
        // Keep this AppLovin SDK version the same as in react-native-applovin-max.podspec
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", exact: "13.6.3")
    ],
    targets: [
        .target(
            name: "react-native-applovin-max",
            dependencies: [
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode")
            ],
            path: "ios",
            publicHeadersPath: ".",
            cSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1")
            ],
            cxxSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                // The prebuilt React Native has a different ABI in Debug and in Release
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release))
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation")
            ]
        )
    ],
    cxxLanguageStandard: .cxx20
)
