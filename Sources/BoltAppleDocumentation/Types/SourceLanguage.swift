//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

import Foundation

public enum SourceLanguage {

  case swift, objc, data

  public var languagePrefix: String {
    switch self {
    case .swift:
      return "ls"
    case .objc:
      return "lc"
    case .data:
      return "ld"
    }
  }

  /// - SeeAlso: https://github.com/swiftlang/swift-docc-render/blob/8f504a9/src/constants/Language.js
  public init?(urlLanguage language: String) {
    switch language {
    case "objc":
      self = .objc
    case "swift":
      self = .swift
    default:
      return nil
    }
  }

}
