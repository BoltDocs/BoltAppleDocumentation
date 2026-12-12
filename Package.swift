// swift-tools-version:6.4
//
// Copyright (C) 2026 Bolt Contributors
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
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
