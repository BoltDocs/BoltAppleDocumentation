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
