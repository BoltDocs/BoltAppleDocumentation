//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

import Foundation

import GRDB

public struct CacheDBRefEntity: Codable, TableRecord, FetchableRecord, Sendable {

  public enum CodingKeys: String, CodingKey {
    case rowId = "row_id"
    case uuid = "uuid"
    case dataId = "data_id"
    case offset = "offset"
    case length = "length"
  }

  public static let databaseTableName = "refs"

  public var rowId: String
  public var uuid: String
  public var dataId: Int
  public var offset: Int
  public var length: Int

}
