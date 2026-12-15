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
                      url: "https://github.com/PassySRL/PassyCorePackage/releases/download/1.0.56/PassyAbstractions-1.0.56.xcframework.zip", checksum: "68d2618ba6a4d28c9cb54d4582317f159fb6375da376b3696c7fe8b0d3144bdd"),
        .binaryTarget(name: "PassyDiagnostics",
                      url: "https://github.com/PassySRL/PassyCorePackage/releases/download/1.0.56/PassyDiagnostics-1.0.56.xcframework.zip", checksum: "d2eaa09f450847a223a69dbf6326a3ddee56377f1609aa9db6bd01669a84a53d"),
        .binaryTarget(name: "PassyCore",
                      url: "https://github.com/PassySRL/PassyCorePackage/releases/download/1.0.56/PassyCore-1.0.56.xcframework.zip", checksum: "d2da65b10d91f0b00466bccc95531b36f861bc3e9acf17530deafd65c455ac67"),
        .binaryTarget(name: "PassySecurity",
                      url: "https://github.com/PassySRL/PassyCorePackage/releases/download/1.0.56/PassySecurity-1.0.56.xcframework.zip", checksum: "7269f6137feebdea5ec72713746e79269a987ffcdf7293b2cb341eb75cd5c3d8")
    ]
)
