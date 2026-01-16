// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MagicalRecord",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "MagicalRecord",
            targets: ["MagicalRecord"]
        )
    ],
    targets: [
        .target(
            name: "MagicalRecord",
            path: "Sources/MagicalRecord",
            exclude: [
                "include/MagicalRecordShorthandMethodAliases.h"
            ],
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include"),
                .define("MR_SHORTHAND", to: "0")
            ],
            linkerSettings: [
                .linkedFramework("CoreData")
            ]
        )
    ]
)
