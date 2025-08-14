// swift-tools-version:5.7
import PackageDescription

let package = Package(
  name: "Patrol",
  defaultLocalization: "en",
  platforms: [
    .iOS(.v12),
    .macOS(.v10_14)
  ],
  products: [
    .library(name: "Patrol", targets: ["Patrol"])
  ],
  dependencies: [
    // CocoaAsyncSocket ~> 7.6
    .package(url: "https://github.com/robbiehanson/CocoaAsyncSocket", from: "7.6.5")
  ],
  targets: [
    // C target exposing http_parser to Swift
    .target(
      name: "HTTPParserC",
      path: "Classes/Telegraph/HTTPParserC",
      publicHeadersPath: "."
    ),

    // Main Patrol Swift library
    .target(
      name: "Patrol",
      dependencies: [
        "HTTPParserC",
        .product(name: "CocoaAsyncSocket", package: "CocoaAsyncSocket")
      ],
      path: ".",
      exclude: [
        // Exclude Flutter plugin pieces not available via SPM
        "Classes/SwiftPatrolPlugin.swift",
        "Classes/PatrolPlugin.h",
        "Classes/PatrolPlugin.m",
        // Exclude XCTest runner headers (no implementation; provided for plugin use)
        "Classes/PatrolIntegrationTestIosRunner.h",
        "Classes/PatrolIntegrationTestMacosRunner.h",
        // Exclude C parser sources from Swift target; provided by HTTPParserC
        "Classes/Telegraph/HTTPParserC"
      ],
      sources: [
        "Classes"
      ],
      resources: [
        // Include privacy manifest and localizations
        .process("Resources")
      ]
      // If you need XCTests-related code, define PATROL_ENABLED in your consumer target settings.
      // No explicit XCTest linking is required by default due to compile-time guards.
    )
  ]
)
