// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-6531",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF RFC 6531", targets: ["IETF RFC 6531"]),
        .library(
            name: "IETF RFC 6531 Foundation Integration",
            targets: ["IETF RFC 6531 Foundation Integration"]
        ),
        .library(name: "IETF RFC 6531 RFC 2822", targets: ["IETF RFC 6531 RFC 2822"]),
    ],
    traits: [
        .trait(name: "RFC_2822", description: "Conversions between RFC 6531 mailboxes and RFC 2822 address specifications")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/incits-4-1986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-1123", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5321", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5890", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2822", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF RFC 6531 RFC 2822",
            dependencies: [
                .target(name: "IETF RFC 6531"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123", condition: .when(traits: ["RFC_2822"])),
                .product(name: "IETF RFC 2822", package: "ietf-rfc-2822", condition: .when(traits: ["RFC_2822"])),
            ]
        ),
        .target(
            name: "IETF RFC 6531",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Byte", package: "byte"),
                .product(name: "INCITS 4 1986", package: "incits-4-1986"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 5321", package: "ietf-rfc-5321"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5890", package: "ietf-rfc-5890"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
            ]
        ),
        .target(
            name: "IETF RFC 6531 Foundation Integration",
            dependencies: [
                .target(name: "IETF RFC 6531"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 1123 Foundation Integration", package: "ietf-rfc-1123"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 6531 Tests",
            dependencies: [
                .target(name: "IETF RFC 6531"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 5321", package: "ietf-rfc-5321"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5890", package: "ietf-rfc-5890"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 6531 RFC 2822 Tests",
            dependencies: [
                .target(name: "IETF RFC 6531 RFC 2822"),
                .target(name: "IETF RFC 6531"),
                .product(name: "IETF RFC 2822", package: "ietf-rfc-2822", condition: .when(traits: ["RFC_2822"])),
            ]
        ),
        .testTarget(
            name: "IETF RFC 6531 Foundation Integration Tests",
            dependencies: [
                .target(name: "IETF RFC 6531"),
                .target(name: "IETF RFC 6531 Foundation Integration"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
