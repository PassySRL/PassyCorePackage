// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "PassyCorePackage",
    platforms: [.iOS("15.6"), .watchOS("10.6"), .macCatalyst("15.6")],
    products: [
        .library(name: "PassyCore",
                 targets: ["PassyCoreDependencies"])
    ],
    dependencies: [
        .package(url: "https://github.com/dotnet/signalr-client-swift.git",
                 exact: "1.0.0")
    ],
    targets: [
        .target(name: "PassyCoreDependencies",
                dependencies: ["PassyAbstractions",
                               "PassyDiagnostics",
                               "PassyCore",
                               "PassySecurity",
                               .product(name: "SignalRClient",
                                        package: "signalr-client-swift",
                                        condition: .when(platforms: [.iOS, .macCatalyst, .macOS]))]),
        .binaryTarget(name: "PassyAbstractions",
                      url: "https://github.com/PassySRL/PassyCorePackage/releases/download/1.0.57/PassyAbstractions-1.0.57.xcframework.zip", checksum: "e696a5a250fa59b0e68ee8088a95394f275cb7d47b0496371505249be6714262"),
        .binaryTarget(name: "PassyDiagnostics",
                      url: "https://github.com/PassySRL/PassyCorePackage/releases/download/1.0.57/PassyDiagnostics-1.0.57.xcframework.zip", checksum: "98ed4f3e0a66972469673c80cfb6b8d7e78c7678b8897dbb8932db5d15441220"),
        .binaryTarget(name: "PassyCore",
                      url: "https://github.com/PassySRL/PassyCorePackage/releases/download/1.0.57/PassyCore-1.0.57.xcframework.zip", checksum: "237cdf7e18418dd315b2a8633b0641be6808f792aab417ca9493ef43976efa4f"),
        .binaryTarget(name: "PassySecurity",
                      url: "https://github.com/PassySRL/PassyCorePackage/releases/download/1.0.57/PassySecurity-1.0.57.xcframework.zip", checksum: "63546592a1583783a4f3427658d9efb8a0169e55b515b5c99a760563e29074d3")
    ]
)
