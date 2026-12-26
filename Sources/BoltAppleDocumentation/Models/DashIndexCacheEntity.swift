//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

import Foundation

import GRDB

public struct IndexDBCacheEntity: Codable, TableRecord, FetchableRecord, Sendable {

  public enum CodingKeys: String, CodingKey {
    case id = "id"
    case name = "name"
    case requestKey = "request_key"
    case inheritance = "inheritance"
    case usr = "usr"
    case requestKeyAlias = "request_key_alias"
  }

  public static let databaseTableName = "cache"

  public var id: Int
  public var name: String
  public var requestKey: String
  public var inheritance: String?
  public var usr: String?
  public var requestKeyAlias: String

}
