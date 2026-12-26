// swift-tools-version:6.4
//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

// swiftlint:disable prefixed_toplevel_constant

import PackageDescription

let package = Package(
  name: "BoltAppleDocumentation",
  platforms: [
    .iOS(.v26),
    .macCatalyst(.v27),
    .macOS(.v27),
  ],
  products: [
    .library(
      name: "BoltAppleDocumentation",
      targets: ["BoltAppleDocumentation"],
    ),
  ],
  dependencies: [
    .package(url: "https://github.com/groue/GRDB.swift.git", revision: "v7.4.1"),
  ],
  targets: [
    .target(
      name: "BoltAppleDocumentation",
      dependencies: [
        .product(name: "GRDB", package: "GRDB.swift"),
      ],
      swiftSettings: [
        .unsafeFlags(["-warn-soft-deprecated"]),
        .enableUpcomingFeature("MemberImportVisibility"),
      ]
    ),
    .testTarget(
      name: "BoltAppleDocumentationTests",
      dependencies: ["BoltAppleDocumentation"],
      swiftSettings: [
        .unsafeFlags(["-warn-soft-deprecated"]),
        .enableUpcomingFeature("MemberImportVisibility"),
      ]
    ),
  ]
)

// swiftlint:enable prefixed_toplevel_constant
